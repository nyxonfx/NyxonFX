// NyxonFX — email request relay, as a Cloudflare Worker.
//
// The app's "Automatic email creation" form posts here (POST /request).
// The worker checks the fields, limits each IP to a few requests an hour,
// keeps the request in KV, and forwards it to the support Telegram chat
// through the Bot API. The bot token never ships in the APK: it lives only
// here, as a Worker secret. api.telegram.org is reached from Cloudflare,
// not from the user's phone, so it works where Telegram is filtered.
//
// Routes
//   GET  /          health: {"ok":true,"service":"nyxonfx-email-request"}
//   POST /request   {service, telegram, rubika, email, appVersion, locale,
//                    nonce, ts} -> {"ok":true,"requestId":"NX-XXXXXX"}
//   POST /tg        Telegram webhook: /start (welcome + this chat's id),
//                   and in the admin chat /done, /get, /list, /help
//
// Bindings (wrangler.toml / dashboard)
//   BOT_TOKEN       secret: the bot's token from @BotFather
//   ADMIN_CHAT_ID   secret or var: the chat that gets the requests
//   WEBHOOK_SECRET  secret (recommended): Telegram sends it in
//                   X-Telegram-Bot-Api-Secret-Token on every update
//   REQUESTS        KV namespace: requests, nonces and rate limits
//   RATE_PER_HOUR   var (optional): requests per IP per hour, default 3
//   STORE_NOTES     var (optional): "1" keeps /done's note in KV; by
//                   default only the email is kept (a note may hold a
//                   password, which is better not stored at all)
//
// Nothing here stores IP addresses: the rate limit key is a hash of the IP
// and the hour, and it expires with the hour.

const SERVICES = { firefox: "Firefox account email", proton: "Proton account" };
const TELEGRAM_RE = /^[A-Za-z][A-Za-z0-9_]{3,30}[A-Za-z0-9]$/;
const RUBIKA_RE = /^[A-Za-z][A-Za-z0-9_.]{1,30}[A-Za-z0-9]$/;
const EMAIL_RE = /^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*\.[A-Za-z]{2,24}$/;
const NONCE_RE = /^[0-9a-f]{16,64}$/;
const MAX_BODY = 4096;
const REQUEST_TTL = 60 * 60 * 24 * 30; // a request is kept 30 days
const NONCE_TTL = 60 * 60 * 48;
const CLOCK_SKEW = 60 * 60 * 24; // ts may be a day off the worker's clock

// In-memory fallback for the rate limit when no KV is bound (one isolate
// only: good enough for a test deployment, not for production).
const memory = new Map();

function json(body, status = 200, headers = {}) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...headers },
  });
}

function handle(v) {
  const t = typeof v === "string" ? v.trim() : "";
  return t.startsWith("@") ? t.slice(1) : t;
}

// Checks a request body; answers {fields} or {error}.
export function validate(body, now = Date.now()) {
  if (!body || typeof body !== "object" || Array.isArray(body)) return { error: "body" };
  const service = body.service;
  if (!Object.hasOwn(SERVICES, service)) return { error: "service" };
  const telegram = handle(body.telegram);
  const rubika = handle(body.rubika);
  if (!telegram && !rubika) return { error: "contact" };
  if (telegram && (!TELEGRAM_RE.test(telegram) || telegram.includes("__"))) return { error: "telegram" };
  if (rubika && !RUBIKA_RE.test(rubika)) return { error: "rubika" };
  const email = typeof body.email === "string" ? body.email.trim() : "";
  if (!email || email.length > 254 || !EMAIL_RE.test(email)) return { error: "email" };
  const nonce = typeof body.nonce === "string" ? body.nonce : "";
  if (!NONCE_RE.test(nonce)) return { error: "nonce" };
  const ts = Number(body.ts);
  if (!Number.isFinite(ts) || Math.abs(ts - now / 1000) > CLOCK_SKEW) return { error: "ts" };
  const short = (v, n) => (typeof v === "string" ? v.slice(0, n).replace(/[^\w.+\- ]/g, "") : "");
  return {
    fields: {
      service,
      telegram: telegram ? "@" + telegram : "",
      rubika: rubika ? "@" + rubika : "",
      email,
      appVersion: short(body.appVersion, 20),
      locale: short(body.locale, 16),
      nonce,
      ts,
    },
  };
}

function escapeHtml(s) {
  return String(s).replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
}

export function requestMessage(id, f) {
  const lines = [
    `📮 <b>New email request</b> <code>${escapeHtml(id)}</code>`,
    `Service: <b>${escapeHtml(SERVICES[f.service])}</b>`,
  ];
  if (f.telegram) lines.push(`Telegram: ${escapeHtml(f.telegram)}`);
  if (f.rubika) lines.push(`Rubika: ${escapeHtml(f.rubika)}`);
  lines.push(`Contact email: <code>${escapeHtml(f.email)}</code>`);
  lines.push(`App: ${escapeHtml(f.appVersion || "?")} · ${escapeHtml(f.locale || "?")}`);
  lines.push("");
  lines.push(`When done: <code>/done ${escapeHtml(id)} new@email.com note</code>`);
  return lines.join("\n");
}

function newId() {
  const alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"; // no 0/O, 1/I
  const bytes = crypto.getRandomValues(new Uint8Array(6));
  return "NX-" + Array.from(bytes, (b) => alphabet[b % alphabet.length]).join("");
}

async function sha256(s) {
  const d = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(s));
  return Array.from(new Uint8Array(d), (b) => b.toString(16).padStart(2, "0")).join("");
}

// True when this IP may send another request this hour (and counts it).
async function allow(env, ip) {
  const limit = Number(env.RATE_PER_HOUR) > 0 ? Number(env.RATE_PER_HOUR) : 3;
  const hour = Math.floor(Date.now() / 3600000);
  const key = "rl:" + (await sha256(ip + ":" + hour)).slice(0, 32);
  if (env.REQUESTS) {
    const n = Number((await env.REQUESTS.get(key)) || 0);
    if (n >= limit) return false;
    await env.REQUESTS.put(key, String(n + 1), { expirationTtl: 3700 });
    return true;
  }
  for (const [k, v] of memory) if (v.hour !== hour) memory.delete(k);
  const e = memory.get(key) || { hour, n: 0 };
  if (e.n >= limit) return false;
  e.n++;
  memory.set(key, e);
  return true;
}

async function telegram(env, method, payload) {
  const res = await fetch(`https://api.telegram.org/bot${env.BOT_TOKEN}/${method}`, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(payload),
  });
  let body = {};
  try {
    body = await res.json();
  } catch (_) {}
  return res.ok && body.ok === true;
}

async function reply(env, chatId, text) {
  return telegram(env, "sendMessage", { chat_id: chatId, text, parse_mode: "HTML", disable_web_page_preview: true });
}

async function handleRequest(request, env) {
  if (!env.BOT_TOKEN || !env.ADMIN_CHAT_ID) return json({ ok: false, error: "not_configured" }, 503);
  const raw = await request.text();
  if (raw.length > MAX_BODY) return json({ ok: false, error: "too_large" }, 413);
  let body;
  try {
    body = JSON.parse(raw);
  } catch (_) {
    return json({ ok: false, error: "json" }, 400);
  }
  const { fields, error } = validate(body);
  if (error) return json({ ok: false, error }, 400);

  // The same nonce again (a retry after a lost answer): the same id.
  const nonceKey = "nonce:" + fields.nonce;
  if (env.REQUESTS) {
    const seen = await env.REQUESTS.get(nonceKey);
    if (seen) return json({ ok: true, requestId: seen });
  }
  const ip = request.headers.get("cf-connecting-ip") || "unknown";
  if (!(await allow(env, ip))) {
    return json({ ok: false, error: "rate_limited" }, 429, { "retry-after": "3600" });
  }
  const id = newId();
  const record = { id, ...fields, status: "open", created: new Date().toISOString() };
  if (env.REQUESTS) {
    await env.REQUESTS.put("req:" + id, JSON.stringify(record), {
      expirationTtl: REQUEST_TTL,
      metadata: { status: "open", service: fields.service, created: record.created },
    });
  }
  const sent = await reply(env, env.ADMIN_CHAT_ID, requestMessage(id, fields));
  if (!sent) return json({ ok: false, error: "telegram" }, 502);
  if (env.REQUESTS) await env.REQUESTS.put(nonceKey, id, { expirationTtl: NONCE_TTL });
  return json({ ok: true, requestId: id });
}

const HELP = [
  "<b>NyxonFX email requests</b>",
  "/list — open requests",
  "/get NX-XXXXXX — one request",
  "/done NX-XXXXXX new@email.com note — mark it done",
  "",
  "The bot cannot write to users first: answer them yourself on Telegram or Rubika.",
].join("\n");

async function handleTelegram(request, env) {
  if (env.WEBHOOK_SECRET && request.headers.get("x-telegram-bot-api-secret-token") !== env.WEBHOOK_SECRET) {
    return new Response("forbidden", { status: 403 });
  }
  let update;
  try {
    update = await request.json();
  } catch (_) {
    return new Response("ok");
  }
  const msg = update && (update.message || update.edited_message);
  if (!msg || !msg.chat || typeof msg.text !== "string") return new Response("ok");
  const chatId = msg.chat.id;
  const text = msg.text.trim();
  const [command, ...args] = text.split(/\s+/);
  const cmd = command.replace(/@\w+$/, "").toLowerCase();
  const isAdmin = env.ADMIN_CHAT_ID && String(chatId) === String(env.ADMIN_CHAT_ID);

  if (cmd === "/start") {
    await reply(
      env,
      chatId,
      `👋 Welcome to NyxonFX support.\nThis chat's id is <code>${escapeHtml(chatId)}</code>` +
        (isAdmin ? "\nThis is the admin chat: requests arrive here.\n\n" + HELP : "\n(Set it as ADMIN_CHAT_ID to receive the requests here.)"),
    );
    return new Response("ok");
  }
  if (!isAdmin) return new Response("ok");

  if (cmd === "/done") {
    const [id, email, ...note] = args;
    if (!id || !email) {
      await reply(env, chatId, "Usage: <code>/done NX-XXXXXX new@email.com note</code>");
      return new Response("ok");
    }
    const key = "req:" + id.toUpperCase();
    const stored = env.REQUESTS ? await env.REQUESTS.get(key) : null;
    if (!stored) {
      await reply(env, chatId, `❓ No request <code>${escapeHtml(id)}</code> (unknown or older than 30 days).`);
      return new Response("ok");
    }
    const r = JSON.parse(stored);
    r.status = "done";
    r.done = new Date().toISOString();
    r.doneEmail = email;
    if (env.STORE_NOTES === "1" && note.length) r.note = note.join(" ");
    await env.REQUESTS.put(key, JSON.stringify(r), {
      expirationTtl: REQUEST_TTL,
      metadata: { status: "done", service: r.service, created: r.created },
    });
    const to = [r.telegram && "Telegram " + r.telegram, r.rubika && "Rubika " + r.rubika].filter(Boolean).join(" / ");
    await reply(
      env,
      chatId,
      `✅ <code>${escapeHtml(r.id)}</code> marked done (${escapeHtml(email)}).\nNow send the details to the user: ${escapeHtml(to)}.`,
    );
    return new Response("ok");
  }
  if (cmd === "/get") {
    const stored = args[0] && env.REQUESTS ? await env.REQUESTS.get("req:" + args[0].toUpperCase()) : null;
    if (!stored) {
      await reply(env, chatId, "❓ Not found.");
      return new Response("ok");
    }
    const r = JSON.parse(stored);
    await reply(env, chatId, requestMessage(r.id, r) + `\n\nStatus: <b>${escapeHtml(r.status)}</b>` + (r.doneEmail ? ` → ${escapeHtml(r.doneEmail)}` : ""));
    return new Response("ok");
  }
  if (cmd === "/list") {
    if (!env.REQUESTS) {
      await reply(env, chatId, "No KV bound.");
      return new Response("ok");
    }
    const list = await env.REQUESTS.list({ prefix: "req:", limit: 1000 });
    const open = list.keys
      .filter((k) => k.metadata && k.metadata.status === "open")
      .sort((a, b) => String(b.metadata.created).localeCompare(String(a.metadata.created)))
      .slice(0, 15);
    await reply(
      env,
      chatId,
      open.length
        ? "Open requests:\n" + open.map((k) => `<code>${escapeHtml(k.name.slice(4))}</code> · ${escapeHtml(k.metadata.service)} · ${escapeHtml(k.metadata.created.slice(0, 16))}`).join("\n")
        : "No open requests.",
    );
    return new Response("ok");
  }
  await reply(env, chatId, HELP);
  return new Response("ok");
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method === "GET" && (url.pathname === "/" || url.pathname === "/health")) {
      return json({ ok: true, service: "nyxonfx-email-request" });
    }
    if (request.method === "POST" && url.pathname === "/request") return handleRequest(request, env);
    if (request.method === "POST" && url.pathname === "/tg") return handleTelegram(request, env);
    return json({ ok: false, error: "not_found" }, 404);
  },
};
