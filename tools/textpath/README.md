# TextOnPath (video kit moduli)

Egasi bergan After Effects paneli «Text on path» (2026-12-07) effektining HTML/SVG + GSAP versiyasi.
So'zlar chiziq bo'ylab orqadan sirpanib kelib joyiga o'tiradi; `*yulduzcha*` ichidagi so'z katta (×1.3) va urg'u rangida.
MOTION.md bo'yicha sakrash yo'q: kritik so'nuvchi prujina (overshoot yo'q).

```html
<script src="assets/textpath.js"></script>
<div id="tp"></div>
<script>
TOP(tl, document.getElementById('tp'), {
  d: 'M60 960 C 300 780, 520 1140, 760 950 S 1000 860, 1040 900', // 1080x1920 koordinatalarida chiziq
  text: "ya'ni *arzimaydi*", at: 12.4,      // boshlanish vaqti (s)
  travel: 320, settle: .7, stagger: .18,    // panel: kirish masofasi, animatsiya vaqti, so'zlar orasi
  size: 78, font: 'Unbounded', color: '#fff', hl: '#FF8FD0',
  line: true, lineColor: 'rgba(180,156,255,.35)'   // chiziqni ham chizish
});
</script>
```

Matn sig'masa, shrift o'zi kichrayadi. O'lchash shrift yuklangandan keyin bo'ladi.
Ishlatilgan: Salut/videos/merci, gotopic/videos/eun-neun, apex-signal-bot/video/bir-foiz.
Asl panel (After Effects uchun, egasining kompyuterida): Window > Extensions > Text on path.
