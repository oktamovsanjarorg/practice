# 18 · Yakuniy imtihon: yashirin nosozliklar

**Bitta g'oya:** haqiqiy ish yangi narsa yozish emas, **boshqa birov buzib ketgan narsani tuzatish**. Bu stack'da **5 ta** mustaqil nosozlik bor. Ularning har biri bootcampning qaysidir moduliga tegishli. Qaysi biriga ekanini aytmayman.

## Qoidalar
- Maslahat so'rama. Faqat `docker compose logs`, `ps`, `inspect`, `exec`, `config` va o'z bilimingdan foydalan.
- Bitta nosozlikni tuzatsang, keyingisi ko'rinadi. Bu normal: real incident'lar ham shunday bo'ladi.
- `api/app.py` ga tegma. Port va servis nomlarini o'zgartirma.
- Har topilmani `ish/TICKET.md` jurnaliga yoz. Intervyuda aynan shu hikoyani aytib berasan.
- Vaqt: maqsad **60 daqiqa**. Vaqtni o'lcha.

## Boshlash
```bash
./bootcamp.sh start 18          # shablon/ → ish/ (shablon'ni o'zgartirma, ish/ da ishla)
cd 18-yakuniy-imtihon/ish
docker compose up -d --build
```

## ✅ Topshirish
`./bootcamp.sh verify 18`. U stack'ni noldan (`down -v`) ko'taradi va foydalanuvchi ko'zi bilan tekshiradi.

## Keyin
1. `intervyu-savollari.md`: 35 ta savolga ovoz chiqarib javob ber.
2. `../../incident-4`: haqiqiy "boss jang".
3. Bootcamp README'dagi 🏆 mezonni yop. Shundan keyin "Docker'ni bilmayman" deyishga asos qolmaydi.
