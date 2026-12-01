# Instagram ofisi (instagram-agent-skill)

Uchta akkaunt: **@voila_ai.uz** (Voilà!), **@gotopic.uz** (Go Topic), **@apextrader_uz** (ApexTrader).

Skillar: `.claude/skills/ig-*` (13 ta, [Jakeschincariol/instagram-agent-skill](https://github.com/Jakeschincariol/instagram-agent-skill), MIT, 2026-12-01 da o'rnatildi va kodi tekshirildi: faqat standart Python, tarmoq yo'q, hech narsa o'zi post qilmaydi).

## Qanday ishlatiladi
Skillar bitta akkaunt uchun yozilgan va `~/.claude/instagram/voice.md` ni o'qiydi. Qaysi akkaunt bilan ishlansa, avval o'shaning fayllarini nusxalang:

```bash
mkdir -p ~/.claude/instagram && cp instagram/voila/voice.md instagram/voila/plan.md ~/.claude/instagram/
```

Keyin: `/ig-reel`, `/ig-caption`, `/ig-plan`, `/ig-viral`, `/ig-audit`, `/ig-profile` va boshqalar.

## Bizning qoidalarimiz (skilldan ustun)
- Ssenariy va izohlar **o'zbek tilida (lotin)**. Skillning `hookscore.py` va `humanize.py` inglizcha matnga moslangan. O'zbekcha matnda ularning balli taxminiy, `caption.py` ning 125 belgi va 5 hashtag tekshiruvi esa to'liq ishlaydi.
- `caption.py` o'zbekcha chaqiriqni (Saqlab qo'ying, Obuna bo'ling) tanimaydi, shuning uchun «no call to action» ogohlantirishi bizda yolg'on.
- **5 tadan ko'p hashtag yo'q.** Instagram 2025-12-18 dan beri 5 tasini hisoblaydi. `inbox/publish.py` ortiqchasini o'zi kesadi.
- Har videoda: obuna bo'ling + layk bosing + «ilova Telegramda ham bor» (bot nomi bilan) + «Foydali bo'lsa, saqlab qo'ying».
- Faqat haqiqiy raqamlar. ApexTrader'da daromad va'dasi yo'q, xavf ogohlantirishi har doim bor.
- Joylash faqat `inbox-agent` navbati orqali (`office/ready/*.json`).
