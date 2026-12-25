# 10 ming obunachi rejasi — Safar AI, ApexTrader va Go Topic (2026-12-17 dan, 30 kun)

Egasi yuborgan reel (Jayant, "Claude 30 kunda 20 054 obunachi") usuli bizning ofisga moslandi.
Egasi tanlovi: Safar AI + ApexTrader, keyin «GoTopic uchun ham qil» (2026-12-17); joylash avtomatik (egasidan tasdiq so'ralmaydi).

## Kunlik sikl (har kuni Toshkent 10:17, rejalashtirilgan vazifa)
1. **Outlier qidirish.** Har akkaunt mavzusida (Safar: chet tili, chet elda ish/hayot, Germaniya/Koreya/Yaponiya/Polsha ishi;
   ApexTrader: trading psixologiyasi, risk, Forex ta'limi; Go Topic: koreys tili, K-pop/K-drama iboralari, TOPIK, Koreyaga ishga borish) so'nggi 7–14 kunda o'z akkauntining o'rtachasidan ≥5x ko'p
   ko'rilgan reellarni top (`ig-viral`, `last30days`; bitta reelni `yt-dlp` bilan ko'rish mumkin).
   O'rtacha emas, outlier. Formulasini ol (hook turi, tuzilma, davomiylik), matni va rasmi ko'chirilmaydi.
   Topilganlar: `instagram/<app>/outliers.md` (sana, havola, ko'rish/obunachi nisbati, formula).
2. **Ssenariy — 8 blokli formula (`instagram/FORMULA-8.md`, egasi 2026-12-17).** Har akkauntga kuniga 2 ta reel (30 kunda ~120 ta). 3 hook + hookscore, 30–40 s (8 blok),
   hook 1 soniyada ekranda. Akkaunt ovozi: `instagram/<app>/voice.md`.
3. **Video.** huashu-motion (`om`), ovozsiz: musiqa + matn (ElevenLabs krediti tugagan; kredit bo'lsa Akmal).
   Safar — har videoda bir nechta til (DE/EN/RU/JA/PL/FR), namuna: `safar-ai/videos/rahmat-6-til`.
   ApexTrader — Aurora, yangi APEX logo, xavf ogohlantirishi; namuna: `apex-signal-bot/video/tiklanish`.
   Go Topic — Aurora (gotopic/src/theme-aurora.css), hangul shrifti, Ho'ri AI ustoz; Sardor ovozi HECH QACHON.
   QA: MOTION.md, flat opening yo'q, 1 s+ to'xtash yo'q (oxirgi kartadan tashqari).
4. **Joylash (avtomatik).** inbox-agent `media` + `office/ready/<id>.json`.
   Vaqtlar (UTC): Safar 13:00 va 15:00; ApexTrader 14:00 va 16:00 (Instagram + Telegram);
   Go Topic 10:00 va 17:00 (inbox-agent ofisining o'z Go Topic slotlari 07:30/12:00/15:30 bilan to'qnashmasin).
5. **Haftalik tahlil (dushanba).** Qaysi hook/format ishladi (`ig-audit`) → keyingi hafta shu formatlar ko'proq.
   Obunachilar soni `progress.md` ga.

## Halol cheklovlar
- 10 000 obunachi kafolat emas: bu natija algoritm va auditoriyaga bog'liq. Biz tezlik va sifatni beramiz.
- Instagram tokenlari (IG_TOKEN_SAFAR, IG_TOKEN_APEXTRADER) yaroqli bo'lmasa, videolar navbatda kutadi.
- Bot, obunachi sotib olish, ommaviy follow/unfollow, spam izohlar — YO'Q (akkaunt bloklanadi).
- ApexTrader: daromad va'dasi, «risksiz», win-rate da'vosi yo'q.

## Progress
| Sana | Safar | ApexTrader | Go Topic | Izoh |
|---|---|---|---|---|
| 2026-12-17 | ? | ? | ? | boshlandi (Safar/Apex tokenlari kutilmoqda) |
| 2026-12-21 | ? | ? | ? | 8 blokli reellar: Safar 2, Apex 2 (navbatda). IG_TOKEN_SAFAR bo'sh, IG_TOKEN_APEXTRADER yaroqsiz (2026-12-21 02:38Z jurnali) — IG'ga joylash to'xtab turibdi; bu rejaning 18–20-dekabr reellari qilinmagan |
| 2026-12-21 (haftalik) | ? | ? | ? | Go Topic 14–20-dekabr: 9 ta reel IG'ga joylandi (lift-4, yil-12-soz, qizil-ruchka, ism-harfi, kun-kpop, oppa-hyeong, sarang-promo, gotopic-1, pasport); ko'rish/obunachi raqamlari bu sessiyaga ochiq emas. Bugun FORMULA-8 bo'yicha 2 ta: soat-330 (12-21 17:00Z), dangsin (12-22 10:00Z) |
| 2026-12-22 | ? | ? | ? | Safar 2, Apex 2 (navbatda). IG_TOKEN_SAFAR yo'q, IG_TOKEN_APEXTRADER yaroqsiz (04:10Z jurnali): tokenlarni Meta bekor qilgan. INBOX_BOT_TOKEN ham Unauthorized: Telegram ham kutmoqda |
| 2026-12-23 | ? | ? | ? | Safar 2 (yangi-yil, yarim-uch), Apex 2 (funding-20x, besh-long) navbatda. IG_TOKEN_SAFAR yo'q, IG_TOKEN_APEXTRADER yaroqsiz (05:52Z jurnali): Instagram token yangilanguncha kutadi |
| 2026-12-24 | ? | ? | ? | Safar 2 (eshik-yozuvi, sana-03-04), Apex 2 (cross-isolated, sirpanish) navbatda. IG_TOKEN_SAFAR yo'q, IG_TOKEN_APEXTRADER yaroqsiz, INBOX_BOT_TOKEN Unauthorized (03:41Z jurnali): tokenlar yangilanguncha kutadi. Go Topic 2 (qizil-kun, servis) navbatda |
| 2026-12-25 | ? | ? | ? | Safar 2 (lift-qavat, nom-familiya), Apex 2 (mark-price, ortachalash) navbatda. IG_TOKEN_SAFAR yo'q, IG_TOKEN_APEXTRADER yaroqsiz, INBOX_BOT_TOKEN Unauthorized (03:27Z jurnali): tokenlar yangilanguncha kutadi. Go Topic 2 (xavfsizlik, fighting) navbatda |
