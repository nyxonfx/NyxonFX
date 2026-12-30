<div dir="rtl">

# رلهٔ «ساخت ایمیل خودکار» NyxonFX

فرم «ساخت ایمیل خودکار» در برنامه (کارت روی خانهٔ فایرفاکس و Proton) درخواست کاربر را به این ورکر کلادفلر می‌فرستد. ورکر فیلدها را بررسی می‌کند، برای هر IP در ساعت فقط چند درخواست می‌پذیرد (پیش‌فرض ۳)، درخواست را در KV نگه می‌دارد و آن را با ربات تلگرام به گفتگوی پشتیبانی می‌فرستد.

- **توکن ربات هرگز داخل APK نیست**؛ فقط به‌صورت Secret روی ورکر می‌ماند.
- `api.telegram.org` از سرور کلادفلر صدا زده می‌شود، نه از گوشی کاربر؛ پس فیلتر بودن تلگرام در ایران مشکلی ایجاد نمی‌کند. خود برنامه هم درخواست را اول از راه پراکسی ثبت‌نام (یک کانفیگ عمومی) و بعد مستقیم می‌فرستد.
- IP کاربران ذخیره نمی‌شود (برای محدودیت نرخ فقط هش IP و ساعت، با انقضای یک‌ساعته). رمز عبور هیچ‌وقت از کاربر پرسیده نمی‌شود.

## مراحل راه‌اندازی

### ۱. ساخت ربات در تلگرام

1. در تلگرام به [@BotFather](https://t.me/BotFather) پیام بدهید و `/newbot` را بفرستید.
2. یک نام و یک نام کاربری (باید با `bot` تمام شود، مثلاً `nyxonfx_support_bot`) بدهید.
3. BotFather یک **توکن** مثل `123456789:AA...` می‌دهد. آن را جایی امن نگه دارید و به هیچ‌کس ندهید.

### ۲. نصب wrangler و ورود به کلادفلر

به Node.js نسخهٔ ۱۸ یا بالاتر نیاز دارید (روی کامپیوتر خودتان یا یک سرور، نه گوشی):

```bash
cd docs/relay/email-request-worker
npx wrangler login
```

### ۳. ساخت KV

```bash
npx wrangler kv namespace create REQUESTS
```

شناسه‌ای (`id`) را که چاپ می‌شود در `wrangler.toml` به‌جای `PUT_THE_KV_NAMESPACE_ID_HERE` بگذارید.

### ۴. تنظیم Secretها

```bash
npx wrangler secret put BOT_TOKEN        # توکن BotFather
npx wrangler secret put WEBHOOK_SECRET   # یک رشتهٔ تصادفی، مثلاً خروجی: openssl rand -hex 24
npx wrangler secret put ADMIN_CHAT_ID    # فعلاً یک عدد موقت مثل 0؛ در مرحلهٔ ۷ درستش می‌کنید
```

### ۵. انتشار ورکر

```bash
npx wrangler deploy
```

آدرسی مثل `https://nyxonfx-email-request.<SUBDOMAIN>.workers.dev` چاپ می‌شود. با باز کردن آن در مرورگر باید `{"ok":true,...}` ببینید.

### ۶. وصل کردن وب‌هوک تلگرام

به‌جای `<TOKEN>`، `<WORKER>` و `<WEBHOOK_SECRET>` مقدارهای خودتان را بگذارید:

```bash
curl "https://api.telegram.org/bot<TOKEN>/setWebhook" \
  -d "url=https://<WORKER>/tg" \
  -d "secret_token=<WEBHOOK_SECRET>" \
  -d 'allowed_updates=["message"]'
```

باید `"ok":true` برگردد. (این دستور را جایی اجرا کنید که تلگرام باز است، مثلاً سرور خارج یا با VPN.)

### ۷. پیدا کردن ADMIN_CHAT_ID

1. در تلگرام ربات خودتان را باز کنید و `/start` بفرستید (یا ربات را به گروه پشتیبانی اضافه کنید و آنجا `/start` بفرستید).
2. ربات شناسهٔ همان گفتگو را جواب می‌دهد، مثلاً `123456789` (برای گروه عددی منفی مثل `-100...`).
3. آن را تنظیم کنید و دوباره منتشر کنید:

```bash
npx wrangler secret put ADMIN_CHAT_ID
```

دوباره `/start` بفرستید؛ این بار ربات می‌گوید «This is the admin chat».

### ۸. معرفی آدرس به برنامه

در `remote/config.json` (روی شاخهٔ `main`) مقدار `emailRequestUrl` را بگذارید:

```json
"emailRequestUrl": "https://nyxonfx-email-request.<SUBDOMAIN>.workers.dev/request"
```

برنامه این فایل را هنگام باز شدن و هر ۴ ساعت می‌خواند؛ تا وقتی این مقدار خالی است، فرم به‌جای ارسال، دکمهٔ «کپی و ارسال در تلگرام ‎@nyxonfx» را نشان می‌دهد. (می‌توانید آدرس را هنگام ساخت برنامه هم با `--dart-define=EMAIL_REQUEST_URL=...` بدهید.)

## کار روزانه در تلگرام (فقط در گفتگوی ادمین)

| دستور | کار |
| --- | --- |
| `/list` | درخواست‌های باز |
| `/get NX-XXXXXX` | جزئیات یک درخواست |
| `/done NX-XXXXXX new@email.com یادداشت` | علامت «انجام شد»؛ ربات آیدی تلگرام/روبیکای کاربر را یادآوری می‌کند |

ربات نمی‌تواند اول به کاربر پیام بدهد؛ ایمیل ساخته‌شده را خودتان در تلگرام یا روبیکا برای کاربر بفرستید. یادداشت `/done` به‌طور پیش‌فرض ذخیره نمی‌شود (ممکن است رمز باشد)؛ برای ذخیره، `STORE_NOTES = "1"` بگذارید.

## آزمون

```bash
node --test docs/relay/email-request-worker/worker.test.mjs
```

</div>

---

# NyxonFX "automatic email creation" relay

The app's **Automatic email creation** form (a card on the Firefox and Proton homes) posts the user's request to this Cloudflare Worker. The worker validates the fields, allows a few requests per IP per hour (3 by default), keeps the request in KV, and forwards it to the support Telegram chat through a bot.

- **The bot token never ships in the APK**: it is a Worker secret only.
- `api.telegram.org` is called from Cloudflare, not from the user's phone, so Telegram being filtered in Iran does not matter. The app itself posts through the sign-up proxy (a public config) first, then directly.
- No IP address is stored (the rate limit keeps a hash of IP + hour that expires with the hour). The form never asks for a password.

## API

`POST /request` with JSON `{service: "firefox"|"proton", telegram, rubika, email, appVersion, locale, nonce, ts}` (Telegram or Rubika required; `nonce` 16–64 hex, `ts` Unix seconds within a day). Answers `{"ok":true,"requestId":"NX-XXXXXX"}`; `400 {"ok":false,"error":"<field>"}`; `429` with `Retry-After: 3600`; `502 {"error":"telegram"}` when the Bot API refused; `503 {"error":"not_configured"}` without `BOT_TOKEN`/`ADMIN_CHAT_ID`. The same `nonce` again answers the same id (a retry after a lost answer sends nothing twice).

`POST /tg` is the Telegram webhook (checked against `WEBHOOK_SECRET`): `/start` answers with the chat's id; in the admin chat `/list`, `/get <id>`, `/done <id> <email> <note>`.

## Setup

1. **Bot**: message [@BotFather](https://t.me/BotFather), `/newbot`, pick a name and a username ending in `bot`, keep the **token** it gives you secret.
2. **Wrangler** (Node 18+): `cd docs/relay/email-request-worker && npx wrangler login`
3. **KV**: `npx wrangler kv namespace create REQUESTS`, put the printed `id` in `wrangler.toml`.
4. **Secrets**:
   ```bash
   npx wrangler secret put BOT_TOKEN        # the BotFather token
   npx wrangler secret put WEBHOOK_SECRET   # any random string, e.g. openssl rand -hex 24
   npx wrangler secret put ADMIN_CHAT_ID    # a placeholder such as 0 for now (step 7)
   ```
5. **Deploy**: `npx wrangler deploy` → `https://nyxonfx-email-request.<SUBDOMAIN>.workers.dev` (opening it shows `{"ok":true,...}`).
6. **Webhook** (from a network where Telegram is reachable):
   ```bash
   curl "https://api.telegram.org/bot<TOKEN>/setWebhook" \
     -d "url=https://<WORKER>/tg" -d "secret_token=<WEBHOOK_SECRET>" \
     -d 'allowed_updates=["message"]'
   ```
7. **ADMIN_CHAT_ID**: send `/start` to the bot (or in the support group after adding the bot); it replies with the chat id. `npx wrangler secret put ADMIN_CHAT_ID` with that id; `/start` again now says "This is the admin chat".
8. **App**: set `"emailRequestUrl": "https://nyxonfx-email-request.<SUBDOMAIN>.workers.dev/request"` in `remote/config.json` on `main` (read at start and every 4 hours). Until then the form offers "Copy the request and send it on Telegram @nyxonfx" instead of sending. A build can also set `--dart-define=EMAIL_REQUEST_URL=...`.

The bot cannot message users first: answer them yourself on Telegram or Rubika. `/done`'s note is not stored unless `STORE_NOTES = "1"`.

## Test

```bash
node --test docs/relay/email-request-worker/worker.test.mjs
```
