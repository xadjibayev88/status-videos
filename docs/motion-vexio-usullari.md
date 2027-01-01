# Motion usullari: vexio.whop.site namunalaridan (egasi 2027-01-01: «videolarda ishlatamiz»)

Sahifa: https://vexio.whop.site/ (ochiq namunalar). Pullik to'plami (oyiga €29,99) olinmagan. Bu yerda faqat usullar: videolarning o'zi, logolari va matnlari ko'chirilmaydi, har doim o'z sahnamiz chiziladi.

| Usul | Qanday ishlaydi | Bizda qayerga mos |
|---|---|---|
| Yozuv xiralikdan tiniqlashadi | So'z harfma-harf chapdan o'ngga, xiradan tiniqqa o'tadi; ketishda ham xiralashib ketadi | Hamma video sarlavhasi |
| Bitta urg'uli so'z | Sarlavha 2-4 so'z, faqat bittasi rangli | Hook va foyda jumlalari |
| Og'gan kartalar | Ilova oynasi yengil 3D burchakda suzadi, soya polga tushadi, keyingi sahnada aylanib o'tadi | GoTopic, Voilà, Safar AI ekranlari |
| Telefon + uchayotgan belgilar | Telefon o'rtada, atrofdagi belgilar uning ichiga yig'iladi | So'zlar, tillar, tangalar |
| 3D xarita va yo'l | Tunda shahar, yorug' chiziq o'sib boradi, kamera yaqinlashib orqasidan yuradi, oxirida nuqtaga tushadi | Safar AI, o'quv yo'li |
| Karta dastasi | Kartalar taxlanadi, bittasi oldinga chiqib, qurilmaga yaqinlashadi, yashil belgi | Apexory to'lov va natija |
| Rangli fon almashinuvi | Har so'zda fon butunlay boshqa rang, zarbga tushadi | Tez hook |
| Harfning shaklga aylanishi | So'zdagi «o» ko'zga, keyin 3D halqaga aylanadi, kamera ichidan o'tadi | Logo va nom ochilishi |
| Osmon kayfiyati | Bir xil sahna kun, yomg'ir, shom, tunga o'zgaradi, kartalar almashadi | Seriya, eslatma videolari |
| Shaklning logoga yig'ilishi | Oxirgi karta kichrayib ilova belgisiga aylanadi, nomi tiniqlashadi, 1,5-2 s tinch turadi | Har video oxiri |
| Gapiruvchi odam ustida grafika | Pauzalar kesiladi, 1-3 so'zli subtitr, bosh atrofida belgilar, oxirgi gapda kadr oq-qora | Intervyu va UGC |

Umumiy ritm: 9-15 soniya, 4-6 sahna, har sahnada bitta fikr, kamera to'xtamay silliq yuradi, kesish kam. Uzunroq o'zbekcha videolarda matn kamida 1,2 s tiniq turadi.

## Qayerda ishlaydi (2027-01-01)

- **GoTopic, Voilà, Safar AI, Apexory** — `inbox-agent/office/kino/usullar.js`: sahnalar `yol`, `dasta`, `yigil`, `kayfiyat`, yozuv usuli `tiniq`, logo usuli `yigil`. Ofis videolarida kamida bittasi majburiy (`tekshir.py`), ketma-ket takrorlanmaydi. Yangi video so'ralganda ham shu dvigatel ishlatiladi.
- **Apexory Reels** — `Apex_Agent_Gemini/kino_reels.py`: har chorlovda va natijalarning yarmida. Signal videosida kirish, TP va stop ro'yxati avvalgidek turadi.
- **@h6yotiy** — `status-agent/kino/olam/osmon.js`: osmon kayfiyati va xiradan tiniqlashadigan so'zlar (6 dunyodan biri, navbat bilan).
- **Bilarmidingiz, apex_wealths** — `shorts-agent/agent/looks.py`: `center_focus`, `lower_focus`, `focus_big`.
- Hali qilinmagan: harfning shaklga aylanishi, rangli fon almashinuvi, gapiruvchi odam ustidagi grafika.
