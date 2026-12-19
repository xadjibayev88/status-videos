---
name: sync-mascot
description: Maskot (pal/), maskot sahnalari (Celebrate), «qaytdingiz» va tanishuv (Intro) kodini 4 ilovaga (GoTopic, Safar AI, Voilà, ApexTrader) bir xil ko'chiradi. Shu fayllardan birini bitta ilovada o'zgartirganingizdan keyin ishlating.
---
# Maskotni 4 ilovaga sinxronlash

Umumiy fayllar: `Celebrate.tsx`, `celebrate.css`, `WelcomeBack.tsx`, `Intro.tsx`, `intro.css`, `pal/*`. Ular to'rt ilovada aynan bir xil turishi kerak; farq faqat har ilovaning `App.tsx` va `ZiyoMascot.tsx` dagi ulanishida (maskot turi: gotopic→cat, apex→blob, safar→pilot, voila→beret).

1. O'zgarishni bitta ilovada qiling va tekshiring.
2. `bash /home/user/status-videos/tools/sync-mascot.sh <o'sha ilova>` (gotopic | safar | voila | apex).
3. Har ilovada: Safar, GoTopic, Voilà — `npm run typecheck && npm run build`; Apex — `cd platform/web && npx tsc --noEmit -p . && npm run build`.
4. Har ilovani o'z `/deploy` skill'i bo'yicha chiqaring.
