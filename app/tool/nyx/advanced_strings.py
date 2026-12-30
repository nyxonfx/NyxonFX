"""Adds NyxonFX Advanced features' strings to app_en.arb and app_fa.arb.

Run from app/: python3 tool/nyx/advanced_strings.py. Keys already in
a file are left alone. Other languages fall back to English (gen-l10n).
"""
import json
import pathlib

S = {
 "nyxAdvSection": ("Advanced features", "قابلیت‌های پیشرفته"),
 "nyxAdvSectionHint": ("Optional modules, all off until you turn them on. A module that is off does nothing.", "ماژول‌های اختیاری؛ همه خاموش‌اند تا خودتان روشنشان کنید. ماژول خاموش هیچ کاری نمی‌کند."),
 "nyxAdvRemove": ("Remove", "حذف"),
 "nyxAdvTest": ("Test", "تست"),
 "nyxAdvTesting": ("Testing…", "در حال تست…"),
 "nyxAdvConnect": ("Connect", "اتصال"),
 "nyxAdvNeedsEngine": ("Needs the public configs engine (Android app).", "به موتور کانفیگ‌های عمومی نیاز دارد (نسخه اندروید)."),
 "nyxAdvAndroidOnly": ("Available on Android only.", "فقط در اندروید در دسترس است."),
 "nyxAdvNoConfigs": ("Add your own configs in the Configs tab first.", "اول کانفیگ‌های خودتان را در زبانه کانفیگ‌ها اضافه کنید."),
 # 1. Kill switch & Network Lock
 "nyxAdvKill": ("Smart Kill Switch & Network Lock", "کیل‌سوییچ هوشمند و قفل شبکه"),
 "nyxAdvKillHint": ("Always-on guidance, auto-reconnect, trusted networks", "راهنمای VPN همیشه روشن، اتصال دوباره خودکار، شبکه‌های مورد اعتماد"),
 "nyxAdvKillTitle": ("Kill switch", "کیل‌سوییچ"),
 "nyxAdvKillSteps": ("Android blocks traffic outside a VPN only through its own setting; no app can do it alone. Open the VPN settings, tap the gear beside NyxonFX, then turn on 1) Always-on VPN and 2) Block connections without VPN (lockdown). Lockdown also blocks the internet while NyxonFX switches servers or is off.", "اندروید فقط با تنظیم خودش ترافیک بیرون از VPN را مسدود می‌کند و هیچ برنامه‌ای به‌تنهایی نمی‌تواند. تنظیمات VPN را باز کنید، چرخ‌دنده کنار NyxonFX را بزنید و ۱) «VPN همیشه روشن» و ۲) «مسدود کردن اتصال‌های بدون VPN» را روشن کنید. این قفل اینترنت را هنگام عوض شدن سرور یا خاموش بودن NyxonFX هم قطع می‌کند."),
 "nyxAdvKillOpen": ("Open Android's VPN settings", "باز کردن تنظیمات VPN اندروید"),
 "nyxAdvReconnect": ("Auto-reconnect", "اتصال دوباره خودکار"),
 "nyxAdvReconnectHint": ("When the tunnel drops by itself (not when you turn it off), connect again: after 15 s, then less often.", "وقتی تونل خودش قطع شود (نه وقتی شما خاموشش می‌کنید)، دوباره وصل می‌شود: بعد از ۱۵ ثانیه و سپس با فاصله بیشتر."),
 "nyxAdvLockTitle": ("Network Lock", "قفل شبکه"),
 "nyxAdvLock": ("Network Lock", "قفل شبکه"),
 "nyxAdvLockHint": ("On a network that is not trusted, with the VPN off: warn or connect", "در شبکه‌ای که مورد اعتماد نیست و VPN خاموش است: هشدار یا اتصال"),
 "nyxAdvLockNow": ("Current network", "شبکه فعلی"),
 "nyxAdvLockTrusted": ("Trusted", "مورد اعتماد"),
 "nyxAdvLockUntrusted": ("Not trusted", "غیرقابل اعتماد"),
 "nyxAdvLockWarn": ("Warn me (notification)", "هشدار بده (اعلان)"),
 "nyxAdvLockConnect": ("Connect the VPN by itself", "VPN را خودکار وصل کن"),
 "nyxAdvLockTrustMobile": ("Trust mobile data", "اعتماد به داده همراه"),
 "nyxAdvLockAddWifi": ("Trust the current Wi-Fi", "اعتماد به وای‌فای فعلی"),
 "nyxAdvLockLocationHint": ("Android shows the Wi-Fi's name only with the location permission. It stays on this phone.", "اندروید نام وای‌فای را فقط با مجوز موقعیت مکانی نشان می‌دهد. این نام روی همین گوشی می‌ماند."),
 "nyxAdvLockNoSsid": ("No Wi-Fi name: connect to Wi-Fi, allow location and turn location on.", "نام وای‌فای در دسترس نیست: به وای‌فای وصل شوید، مجوز موقعیت را بدهید و موقعیت مکانی را روشن کنید."),
 "nyxAdvLockNote": ("Network Lock and auto-reconnect run while NyxonFX is open or connected (Android may stop a closed app). For full protection use Always-on VPN with lockdown above.", "قفل شبکه و اتصال دوباره خودکار تا وقتی NyxonFX باز یا وصل است کار می‌کنند (اندروید ممکن است برنامه بسته را متوقف کند). برای محافظت کامل از «VPN همیشه روشن» با قفل بالا استفاده کنید."),
 "nyxAdvLockWarnTitle": ("Untrusted network", "شبکه غیرقابل اعتماد"),
 "nyxAdvLockWarnBody": ("{network} is not on your trusted list and the VPN is off.", "{network} در فهرست مورد اعتماد شما نیست و VPN خاموش است."),
 "nyxAdvNetWifiHidden": ("Wi-Fi (name hidden)", "وای‌فای (نام پنهان)"),
 "nyxAdvNetMobile": ("Mobile data", "داده همراه"),
 "nyxAdvNetNone": ("Offline", "بدون اتصال"),
 # 2. Speed test & smart select
 "nyxAdvSpeed": ("Speed test & smart select", "تست سرعت و انتخاب هوشمند"),
 "nyxAdvSpeedRowHint": ("Real download test; rank configs by latency, jitter and loss", "تست دانلود واقعی؛ رتبه‌بندی کانفیگ‌ها با تاخیر، جیتر و افت بسته"),
 "nyxAdvSpeedTitle": ("Speed test", "تست سرعت"),
 "nyxAdvSpeedHint": ("Downloads up to 10 MB from Cloudflare's speed test through the connected public config (or the chosen one) and times it.", "تا ۱۰ مگابایت از سرویس تست سرعت Cloudflare از طریق کانفیگ عمومی وصل‌شده (یا انتخاب‌شده) دانلود و زمان‌گیری می‌کند."),
 "nyxAdvSpeedRun": ("Run speed test", "اجرای تست سرعت"),
 "nyxAdvSpeedLatency": ("Latency", "تاخیر"),
 "nyxAdvSpeedFailed": ("The test did not finish: {error}", "تست کامل نشد: {error}"),
 "nyxAdvSpeedNothing": ("No public config connected or chosen", "هیچ کانفیگ عمومی وصل یا انتخاب نشده است"),
 "nyxAdvSpeedNote": ("A speed test uses data (up to 10 MB). Firefox 50GB is not measured here; use Connection Doctor. Scores: median + 2 × jitter + 15 ms per lost percent; lower is better.", "تست سرعت داده مصرف می‌کند (تا ۱۰ مگابایت). فایرفاکس ۵۰ گیگ اینجا اندازه‌گیری نمی‌شود؛ از «دکتر اتصال» استفاده کنید. امتیاز: میانه + ۲ × جیتر + ۱۵ میلی‌ثانیه برای هر درصد افت؛ کمتر بهتر است."),
 "nyxAdvSelectTitle": ("Smart select", "انتخاب هوشمند"),
 "nyxAdvSelectHint": ("Each of your configs (the 12 most promising) is tested several times; the score weighs latency, jitter and packet loss.", "هر کدام از کانفیگ‌های شما (۱۲ مورد امیدوارکننده‌تر) چند بار تست می‌شود؛ امتیاز، تاخیر و جیتر و افت بسته را با هم می‌سنجد."),
 "nyxAdvSelectRun": ("Score my configs", "امتیازدهی کانفیگ‌ها"),
 "nyxAdvSelectConnect": ("Connect to best", "اتصال به بهترین"),
 "nyxAdvSelectNone": ("No config answered.", "هیچ کانفیگی پاسخ نداد."),
 "nyxAdvSelectDone": ("Chosen: {name}", "انتخاب شد: {name}"),
 "nyxAdvAutoSelect": ("Auto select", "انتخاب خودکار"),
 "nyxAdvAutoSelectHint": ("When the app starts, the best-scoring config becomes the chosen one", "با باز شدن برنامه، کانفیگ با بهترین امتیاز انتخاب می‌شود"),
 "nyxAdvProbeLine": ("{median} ms · jitter {jitter} ms · loss {loss}%", "{median} میلی‌ثانیه · جیتر {jitter} · افت {loss}٪"),
 "nyxAdvProbeDead": ("No answer", "بدون پاسخ"),
 # 3. Profiles
 "nyxAdvProfiles": ("One-click profiles", "پروفایل‌های یک‌کلیکی"),
 "nyxAdvProfilesHint": ("Max privacy, High speed, Streaming, Gaming", "حداکثر حریم خصوصی، سرعت بالا، استریم، بازی"),
 "nyxAdvProfilePrivacy": ("Max privacy", "حداکثر حریم خصوصی"),
 "nyxAdvProfilePrivacyHint": ("Quad9 encrypted DNS, everything through the tunnel (Iranian sites too), whole device, no WARP", "DNS رمزنگاری‌شده Quad9، همه ترافیک از تونل (سایت‌های ایرانی هم)، کل دستگاه، بدون WARP"),
 "nyxAdvProfileSpeed": ("High speed", "سرعت بالا"),
 "nyxAdvProfileSpeedHint": ("Cloudflare DNS, Iranian sites direct, WARP fallback, switch away from configs over 200 ms", "DNS کلادفلر، سایت‌های ایرانی مستقیم، WARP پشتیبان، تعویض کانفیگ‌های بالای ۲۰۰ میلی‌ثانیه"),
 "nyxAdvProfileStreaming": ("Streaming", "استریم"),
 "nyxAdvProfileStreamingHint": ("Steady over fast: a config is kept through short slow spells (up to 600 ms) so videos do not stall", "پایداری مهم‌تر از سرعت: کانفیگ در کندی‌های کوتاه (تا ۶۰۰ میلی‌ثانیه) عوض نمی‌شود تا ویدیو قطع نشود"),
 "nyxAdvProfileGaming": ("Gaming", "بازی"),
 "nyxAdvProfileGamingHint": ("Low delay first: configs over 150 ms are left quickly; Iranian sites direct", "اول تاخیر کم: کانفیگ‌های بالای ۱۵۰ میلی‌ثانیه سریع عوض می‌شوند؛ سایت‌های ایرانی مستقیم"),
 "nyxAdvProfileActive": ("Active", "فعال"),
 "nyxAdvProfileChanged": ("Changed since", "از آن زمان تغییر کرده"),
 "nyxAdvProfileApplied": ("{name} applied", "{name} اعمال شد"),
 "nyxAdvProfileNote": ("A profile only sets settings that already exist (DNS, TLS fragmentation, WARP, Iranian sites direct, connection type, the public engine's switching). You can change any of them afterwards; the profile then shows as changed. The Firefox engine applies them at its next connect.", "پروفایل فقط تنظیمات موجود را تغییر می‌دهد (DNS، تکه‌تکه کردن TLS، WARP، سایت‌های ایرانی مستقیم، نوع اتصال، تعویض موتور عمومی). بعدا می‌توانید هرکدام را عوض کنید؛ آن وقت پروفایل «تغییر کرده» نشان داده می‌شود. موتور فایرفاکس آن‌ها را در اتصال بعدی اعمال می‌کند."),
 # 4. Smart split
 "nyxAdvSplit": ("Smart split tunneling", "تونل‌زنی تقسیمی هوشمند"),
 "nyxAdvSplitHint": ("Gaming and Streaming presets, app groups, search", "پیش‌تنظیم بازی و استریم، گروه برنامه‌ها، جستجو"),
 "nyxAdvSplitPresets": ("Presets", "پیش‌تنظیم‌ها"),
 "nyxAdvSplitGaming": ("Gaming mode", "حالت بازی"),
 "nyxAdvSplitStreaming": ("Streaming mode", "حالت استریم"),
 "nyxAdvSplitPresetHint": ("A preset adds its apps (games; or video and music apps) to the list and makes them the only ones that use the VPN. Others go direct.", "پیش‌تنظیم برنامه‌های خودش (بازی‌ها؛ یا برنامه‌های ویدیو و موسیقی) را به فهرست اضافه می‌کند و فقط همان‌ها از VPN استفاده می‌کنند. بقیه مستقیم می‌روند."),
 "nyxAdvSplitPresetDone": ("{count} apps use the VPN now", "اکنون {count} برنامه از VPN استفاده می‌کنند"),
 "nyxAdvSplitModeBypass": ("All apps use the VPN except the checked ones", "همه برنامه‌ها جز موارد تیک‌خورده از VPN استفاده می‌کنند"),
 "nyxAdvSplitModeOnly": ("Only the checked apps use the VPN", "فقط برنامه‌های تیک‌خورده از VPN استفاده می‌کنند"),
 "nyxAdvSplitPublic": ("Apply to public configs too", "برای کانفیگ‌های عمومی هم اعمال شود"),
 "nyxAdvSplitPublicHint": ("The same per-app list for the public configs' VPN, from the next connect", "همین فهرست برنامه‌ها برای VPN کانفیگ‌های عمومی، از اتصال بعدی"),
 "nyxAdvSplitSearch": ("Search apps", "جستجوی برنامه‌ها"),
 "nyxAdvSplitListOnly": ("Checked apps use the VPN:", "برنامه‌های تیک‌خورده از VPN استفاده می‌کنند:"),
 "nyxAdvSplitListBypass": ("Checked apps go direct:", "برنامه‌های تیک‌خورده مستقیم می‌روند:"),
 "nyxAdvGroupAll": ("All", "همه"),
 "nyxAdvGroupGames": ("Games", "بازی‌ها"),
 "nyxAdvGroupVideo": ("Video", "ویدیو"),
 "nyxAdvGroupAudio": ("Music", "موسیقی"),
 "nyxAdvGroupSocial": ("Social", "شبکه اجتماعی"),
 "nyxAdvGroupOther": ("Other", "سایر"),
 # 5. Stealth
 "nyxAdvStealth": ("Stealth mode", "حالت مخفی"),
 "nyxAdvStealthHint": ("One switch for TLS fragmentation and WARP fallback; fragmentation for public configs", "یک کلید برای تکه‌تکه کردن TLS و WARP پشتیبان؛ تکه‌تکه کردن برای کانفیگ‌های عمومی"),
 "nyxAdvStealthFirefox": ("Firefox 50GB", "فایرفاکس ۵۰ گیگ"),
 "nyxAdvStealthFrag": ("Server name (SNI) split across TCP packets on every connection", "نام سرور (SNI) در هر اتصال بین چند بسته TCP تقسیم می‌شود"),
 "nyxAdvStealthWarp": ("WARP as the automatic fallback when Mozilla is blocked", "WARP به‌عنوان پشتیبان خودکار وقتی موزیلا مسدود است"),
 "nyxAdvStealthEch": ("Encrypted Client Hello stays automatic: used where the relay's name publishes a key; it cannot be forced", "Encrypted Client Hello خودکار می‌ماند: هرجا نام رله کلید منتشر کرده باشد استفاده می‌شود و اجباری‌شدنی نیست"),
 "nyxAdvStealthPublic": ("Public configs (sing-box)", "کانفیگ‌های عمومی (sing-box)"),
 "nyxAdvStealthPublicFrag": ("The TLS handshake is split across TCP segments and TLS records (sing-box's fragment options), from the next connect", "دست‌دهی TLS بین چند بخش TCP و رکورد TLS تقسیم می‌شود (گزینه‌های fragment در sing-box)، از اتصال بعدی"),
 "nyxAdvStealthUnchanged": ("Left as they are", "بدون تغییر"),
 "nyxAdvStealthUnchangedHint": ("Reality, Hysteria2, TUIC and WireGuard configs: they already hide their handshake or do not use TCP", "کانفیگ‌های Reality، Hysteria2، TUIC و WireGuard: یا دست‌دهی‌شان را پنهان می‌کنند یا از TCP استفاده نمی‌کنند"),
 "nyxAdvStealthNote": ("Stealth can make connections a little slower. Turning it off puts back your earlier TLS fragmentation and WARP settings.", "حالت مخفی ممکن است اتصال را کمی کندتر کند. خاموش کردنش تنظیمات قبلی تکه‌تکه کردن TLS و WARP را برمی‌گرداند."),
 # 6. Multi-hop
 "nyxAdvHop": ("Multi-Hop", "چندمرحله‌ای (Multi-Hop)"),
 "nyxAdvHopRowHint": ("Chain two of your configs: entry → exit", "دو کانفیگ خودتان را زنجیر کنید: ورودی → خروجی"),
 "nyxAdvHopTitle": ("Your chains", "زنجیره‌های شما"),
 "nyxAdvHopHint": ("Traffic goes to the entry server first, then to the exit server, then to the internet (sing-box dials the exit through the entry). The entry's operator does not see your destinations; the exit's does not see your address. Two hops are slower; automatic switching is off for a chain.", "ترافیک اول به سرور ورودی، بعد به سرور خروجی و سپس به اینترنت می‌رود (sing-box خروجی را از طریق ورودی شماره‌گیری می‌کند). گرداننده ورودی مقصدهای شما را نمی‌بیند و گرداننده خروجی آدرس شما را. دو مرحله کندتر است و تعویض خودکار برای زنجیره خاموش است."),
 "nyxAdvHopNew": ("New chain", "زنجیره جدید"),
 "nyxAdvHopEntry": ("Entry (first hop)", "ورودی (مرحله اول)"),
 "nyxAdvHopExit": ("Exit (seen by websites)", "خروجی (آنچه سایت‌ها می‌بینند)"),
 "nyxAdvHopName": ("Name (optional)", "نام (اختیاری)"),
 "nyxAdvHopNeedTwo": ("Add at least two configs first.", "اول دست‌کم دو کانفیگ اضافه کنید."),
 "nyxAdvHopUdpNote": ("A Hysteria2 or TUIC exit needs an entry that carries UDP.", "خروجی Hysteria2 یا TUIC به ورودی‌ای نیاز دارد که UDP را منتقل کند."),
 "nyxAdvHopFailed": ("The chain did not start.", "زنجیره شروع نشد."),
 "nyxAdvHopFirefox": ("Firefox 50GB chain", "زنجیره فایرفاکس ۵۰ گیگ"),
 "nyxAdvHopFirefoxHint": ("Front hop already chains: with Public config, Mozilla is reached through a public config (two operators).", "«پرش جلویی» از قبل زنجیره می‌سازد: با «کانفیگ عمومی»، اتصال به موزیلا از طریق یک کانفیگ عمومی انجام می‌شود (دو گرداننده)."),
 "nyxAdvHopNote": ("Chains are kept on this phone only. Multi-Hop hides who you are from each server; it does not make a public server trustworthy.", "زنجیره‌ها فقط روی همین گوشی نگه داشته می‌شوند. چندمرحله‌ای هویت شما را از هر سرور پنهان می‌کند، اما سرور عمومی را قابل اعتماد نمی‌کند."),
 # 7. Privacy report
 "nyxAdvPrivacy": ("Privacy report", "گزارش حریم خصوصی"),
 "nyxAdvPrivacyHint": ("Your traffic and who carries it, on this phone only", "ترافیک شما و اینکه چه کسی آن را منتقل می‌کند، فقط روی همین گوشی"),
 "nyxAdvPrivacyTraffic": ("Traffic (counted on this phone)", "ترافیک (شمارش‌شده روی همین گوشی)"),
 "nyxAdvPrivacySession": ("This session", "این نشست"),
 "nyxAdvPrivacyPublicToday": ("Public configs, through the tunnel today", "کانفیگ‌های عمومی، از تونل امروز"),
 "nyxAdvPrivacyDirectToday": ("Public configs, direct today (Iranian sites)", "کانفیگ‌های عمومی، مستقیم امروز (سایت‌های ایرانی)"),
 "nyxAdvPrivacyPublicMonth": ("Public configs, through the tunnel this month", "کانفیگ‌های عمومی، از تونل این ماه"),
 "nyxAdvPrivacyFirefoxToday": ("Firefox 50GB today", "فایرفاکس ۵۰ گیگ امروز"),
 "nyxAdvPrivacyFirefoxWeek": ("Firefox 50GB, last 7 days", "فایرفاکس ۵۰ گیگ، ۷ روز اخیر"),
 "nyxAdvPrivacyWho": ("Who carries your traffic", "چه کسی ترافیک شما را منتقل می‌کند"),
 "nyxAdvPrivacyNowPublic": ("Now: a public config ({server}), run by its unknown owner", "اکنون: یک کانفیگ عمومی ({server}) که گرداننده‌اش ناشناس است"),
 "nyxAdvPrivacyNowFirefox": ("Now: Firefox 50GB, Mozilla's VPN servers", "اکنون: فایرفاکس ۵۰ گیگ، سرورهای VPN موزیلا"),
 "nyxAdvPrivacyNowOff": ("Now: not connected", "اکنون: وصل نیست"),
 "nyxAdvPrivacyMozilla": ("Firefox 50GB: Mozilla runs the servers and sees your traffic leave them (sites see Mozilla's address).", "فایرفاکس ۵۰ گیگ: موزیلا سرورها را اداره می‌کند و خروج ترافیک شما از آن‌ها را می‌بیند (سایت‌ها آدرس موزیلا را می‌بینند)."),
 "nyxAdvPrivacyPublic": ("Public configs: whoever runs the server carries your traffic and can see where it goes. NyxonFX does not know them.", "کانفیگ‌های عمومی: هر کس سرور را اداره کند ترافیک شما را منتقل می‌کند و می‌تواند مقصدش را ببیند. NyxonFX آن‌ها را نمی‌شناسد."),
 "nyxAdvPrivacyWarp": ("With WARP on, some connections go through Cloudflare.", "با روشن بودن WARP، بعضی اتصال‌ها از Cloudflare عبور می‌کنند."),
 "nyxAdvPrivacyApp": ("What NyxonFX itself does", "خود NyxonFX چه می‌کند"),
 "nyxAdvPrivacyNoAnalytics": ("No analytics, no ads, no NyxonFX account, no servers of its own.", "بدون آنالیتیکس، بدون تبلیغات، بدون حساب NyxonFX و بدون سرور اختصاصی."),
 "nyxAdvPrivacyLogs": ("Logs, settings, accounts and these numbers stay on this phone. An error report leaves only when you share it.", "لاگ‌ها، تنظیمات، حساب‌ها و همین اعداد روی همین گوشی می‌مانند. گزارش خطا فقط وقتی خودتان بفرستید خارج می‌شود."),
 "nyxAdvPrivacyFetches": ("It downloads, without any ID: its settings file and updates from GitHub, public config lists, and Mozilla's or Proton's pages when you sign in.", "بدون هیچ شناسه‌ای این‌ها را دانلود می‌کند: فایل تنظیمات و به‌روزرسانی‌ها از گیت‌هاب، فهرست کانفیگ‌های عمومی، و صفحه‌های موزیلا یا پروتون هنگام ورود."),
 "nyxAdvPrivacyThisReport": ("This report is built on this phone and sent nowhere.", "این گزارش روی همین گوشی ساخته می‌شود و به هیچ جا فرستاده نمی‌شود."),
 "nyxAdvPrivacyNote": ("Numbers come from the app's own meters (Data Saver's meter for public configs, the core's counter for Firefox 50GB) and may differ from your operator's bill.", "اعداد از شمارنده‌های خود برنامه می‌آیند (شمارنده صرفه‌جویی داده برای کانفیگ‌های عمومی و شمارنده هسته برای فایرفاکس ۵۰ گیگ) و ممکن است با صورت‌حساب اپراتور فرق داشته باشند."),
}

PH = {
 "nyxAdvLockWarnBody": {"network": {"type": "String"}},
 "nyxAdvSpeedFailed": {"error": {"type": "String"}},
 "nyxAdvSelectDone": {"name": {"type": "String"}},
 "nyxAdvProbeLine": {"median": {"type": "int"}, "jitter": {"type": "int"}, "loss": {"type": "int"}},
 "nyxAdvProfileApplied": {"name": {"type": "String"}},
 "nyxAdvSplitPresetDone": {"count": {"type": "int"}},
 "nyxAdvPrivacyNowPublic": {"server": {"type": "String"}},
}

here = pathlib.Path(__file__).resolve().parents[2] / "lib" / "l10n"
for lang, idx in (("en", 0), ("fa", 1)):
    p = here / f"app_{lang}.arb"
    text = p.read_text(encoding="utf-8")
    have = json.loads(text)
    lines = []
    for k, v in S.items():
        if k in have:
            continue
        lines.append(f"  {json.dumps(k)}: {json.dumps(v[idx], ensure_ascii=False)}")
        if lang == "en":
            meta = {"description": "NyxonFX Advanced features"}
            if k in PH:
                meta["placeholders"] = PH[k]
            lines.append(f"  {json.dumps('@' + k)}: {json.dumps(meta, ensure_ascii=False)}")
    if not lines:
        continue
    body = text.rstrip()
    assert body.endswith("}")
    body = body[:-1].rstrip() + ",\n" + ",\n".join(lines) + "\n}\n"
    json.loads(body)
    p.write_text(body, encoding="utf-8")
    print(lang, len(lines))
