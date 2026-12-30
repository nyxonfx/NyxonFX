// Run: node --test docs/relay/email-request-worker/
// No npm packages: Node 18+ has fetch, Request, Response and WebCrypto.
import { test, beforeEach } from "node:test";
import assert from "node:assert/strict";
import worker, { validate, requestMessage } from "./worker.js";

class FakeKV {
  constructor() { this.m = new Map(); }
  async get(k) { return this.m.has(k) ? this.m.get(k).v : null; }
  async put(k, v, o = {}) { this.m.set(k, { v, metadata: o.metadata }); }
  async list({ prefix }) {
    return { keys: [...this.m].filter(([k]) => k.startsWith(prefix)).map(([name, e]) => ({ name, metadata: e.metadata })) };
  }
}

let sent;
let env;
beforeEach(() => {
  sent = [];
  globalThis.fetch = async (url, init) => {
    sent.push({ url: String(url), body: JSON.parse(init.body) });
    return new Response(JSON.stringify({ ok: true }), { status: 200 });
  };
  env = { BOT_TOKEN: "123:abc", ADMIN_CHAT_ID: "42", REQUESTS: new FakeKV(), WEBHOOK_SECRET: "s3cret" };
});

const good = () => ({
  service: "firefox", telegram: "@nyxonfx", rubika: "", email: "me@gmail.com",
  appVersion: "1.0.25", locale: "fa", nonce: "0123456789abcdef0123456789abcdef", ts: Math.floor(Date.now() / 1000),
});
const post = (path, body, headers = {}) =>
  worker.fetch(new Request("https://w.example" + path, { method: "POST", body: JSON.stringify(body), headers: { "cf-connecting-ip": "1.2.3.4", ...headers } }), env);

test("validation", () => {
  assert.ok(validate(good()).fields);
  assert.equal(validate({ ...good(), service: "x" }).error, "service");
  assert.equal(validate({ ...good(), telegram: "", rubika: "" }).error, "contact");
  assert.equal(validate({ ...good(), telegram: "@abc" }).error, "telegram");
  assert.equal(validate({ ...good(), email: "nope" }).error, "email");
  assert.equal(validate({ ...good(), nonce: "zz" }).error, "nonce");
  assert.equal(validate({ ...good(), ts: 1 }).error, "ts");
  assert.equal(validate({ ...good(), telegram: "", rubika: "ali.reza" }).fields.rubika, "@ali.reza");
});

test("a request reaches the admin chat and is stored", async () => {
  const res = await post("/request", good());
  assert.equal(res.status, 200);
  const j = await res.json();
  assert.equal(j.ok, true);
  assert.match(j.requestId, /^NX-[A-Z2-9]{6}$/);
  assert.equal(sent.length, 1);
  assert.match(sent[0].url, /api\.telegram\.org\/bot123:abc\/sendMessage$/);
  assert.equal(sent[0].body.chat_id, "42");
  assert.match(sent[0].body.text, /@nyxonfx/);
  assert.ok(await env.REQUESTS.get("req:" + j.requestId));
  // The same nonce again: the same id, no second message.
  const again = await (await post("/request", good())).json();
  assert.equal(again.requestId, j.requestId);
  assert.equal(sent.length, 1);
});

test("three an hour per IP, then 429", async () => {
  for (let i = 0; i < 3; i++) {
    const r = await post("/request", { ...good(), nonce: "a".repeat(31) + i });
    assert.equal(r.status, 200);
  }
  const r = await post("/request", { ...good(), nonce: "b".repeat(32) });
  assert.equal(r.status, 429);
  assert.equal(r.headers.get("retry-after"), "3600");
  // Another IP is not limited.
  const other = await post("/request", { ...good(), nonce: "c".repeat(32) }, { "cf-connecting-ip": "5.6.7.8" });
  assert.equal(other.status, 200);
});

test("bad input and missing secrets", async () => {
  assert.equal((await post("/request", { ...good(), email: "x" })).status, 400);
  const res = await worker.fetch(new Request("https://w.example/request", { method: "POST", body: "{" }), env);
  assert.equal(res.status, 400);
  env.BOT_TOKEN = "";
  assert.equal((await post("/request", good())).status, 503);
});

test("webhook: /start answers the chat id, /done marks a request", async () => {
  const { requestId } = await (await post("/request", good())).json();
  sent = [];
  const tg = (chat, text, secret = "s3cret") => post("/tg", { message: { chat: { id: chat }, text } }, { "x-telegram-bot-api-secret-token": secret });
  assert.equal((await tg(99, "/start", "wrong")).status, 403);
  await tg(99, "/start");
  assert.match(sent.at(-1).body.text, /<code>99<\/code>/);
  // Not the admin: /done does nothing.
  await tg(99, `/done ${requestId} new@proton.me pass`);
  assert.equal(sent.length, 1);
  await tg(42, `/done ${requestId} new@proton.me pass`);
  assert.match(sent.at(-1).body.text, /marked done/);
  const r = JSON.parse(await env.REQUESTS.get("req:" + requestId));
  assert.equal(r.status, "done");
  assert.equal(r.doneEmail, "new@proton.me");
  assert.equal(r.note, undefined); // not stored unless STORE_NOTES=1
  await tg(42, "/list");
  assert.match(sent.at(-1).body.text, /No open requests/);
});

test("the admin message escapes HTML", () => {
  const t = requestMessage("NX-ABC", { ...validate(good()).fields, locale: "<b>" });
  assert.ok(!t.includes("<b><")); // the locale was sanitized
});
