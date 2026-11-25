# 17 · Capstone: Nginx + API + PostgreSQL (production darajasida)

**Bitta g'oya:** shu paytgacha o'rgangan hamma narsani **bitta loyihaga** jamlaysan. Bu modulda yangi mavzu yo'q, faqat imtihon. Yechim namunasi ham yo'q: hammasini bo'sh fayldan o'zing yozasan.

## Arxitektura
```
 brauzer ──► :8817  web (nginx)
                     ├── /        → index.html (statik)
                     └── /api/*   → api:8000 (notes-api, Python)
                                     └──► db:5432 (postgres, volume)
```
`api/app.py` tayyor (15-modulda ishlatgan ilovang). U `/api` prefiksini o'zi olib tashlaydi va parolni `DB_PASSWORD_FILE` dan o'qiy oladi.

## Talablar (verify har birini tekshiradi)
| # | Talab | Qaysi modul |
|---|---|---|
| 1 | `compose.yaml`, `name: bc17`. Host'ga faqat `web` chiqadi (**8817**). `api` va `db` ga tashqaridan kirib bo'lmaydi | 12, 14 |
| 2 | Uchala servis `healthy` holatda, `web` uchun ham healthcheck bor | 10, 15 |
| 3 | `/` statik `index.html` ni, `/api/notes` esa API'ni qaytaradi (nginx config'ni o'zing yozasan) | 14 |
| 4 | API imiji **multi-stage** (builder'da `pip install` + venv, yakuniy imijga faqat venv va kod) va hajmi **< 250 MB** | 08, 09 |
| 5 | API **root emas** | 10 |
| 6 | DB paroli **compose `secrets:`** orqali beriladi. Hech bir konteyner env'ida parol ochiq turmaydi (`POSTGRES_PASSWORD_FILE`, `DB_PASSWORD_FILE`) | 07 |
| 7 | Parol fayli (`secrets/db_password.txt`) git'ga tushmaydi | 07 |
| 8 | API'da RAM limiti va restart siyosati bor | 13, 04 |
| 9 | API loglari aylantiriladi (`logging: options: max-size`) | 03 |
| 10 | `docker compose stop api` **5 soniyadan kam** vaqt oladi | 04, 06 |
| 11 | Ma'lumotlar `down` + `up` dan keyin ham saqlanadi | 11, 15 |

## Ish tartibi (tavsiya)
1. Avval faqat `db` ni healthy qil, keyin `api`, keyin `web`. Har bosqichdan keyin `docker compose ps`.
2. Har talabni alohida yop va `verify` bilan tekshir. Hammasini birdaniga qilma.
3. Tugatgach, papkani **o'chirib**, README'ga qaramasdan qayta yozib ko'r. Shu "bilaman" degani.

## ✅ Topshirish
`./bootcamp.sh verify 17`
