# 07 · ENV, ARG va sirlar

**Bitta g'oya:** `ARG` faqat **build vaqtida** yashaydi. `ENV` esa imijga yozilib, **har bir konteynerda** qoladi. Lekin ikkalasi ham sir saqlash uchun **emas**: build argumentlari imij tarixiga yozilib qoladi.

## Nega bu muhim
Bitta imijni dev, staging va prod'da ishlatish uchun sozlama ishga tushish vaqtida berilishi kerak (`-e`). Versiya esa build vaqtida beriladi. Sirni `ARG` yoki `ENV` orqali berib, uni registry'ga push qilish esa jiddiy xavfsizlik hodisasi.

## Jadval
| | Qachon mavjud | Qanday beriladi | Konteynerda ko'rinadimi |
|---|---|---|---|
| `ARG X` | faqat build | `--build-arg X=1` | yo'q (lekin `history` da qoladi!) |
| `ENV X=1` | build + ishlash | Dockerfile, `-e X=2` bilan almashtiriladi | ha |
| `ARG` → `ENV` | ikkalasida | `ARG V` + `ENV V=$V` | ha |

## Ko'r va takrorla
```dockerfile
FROM alpine:3.20
ARG APP_VERSION=dev
ENV APP_VERSION=$APP_VERSION APP_ENV=dev
LABEL org.opencontainers.image.version=$APP_VERSION
```
```bash
docker build --build-arg APP_VERSION=1.2.3 -t demo07 .
docker run --rm demo07 env | grep APP_
docker run --rm -e APP_ENV=prod demo07 env | grep APP_ENV
docker image inspect -f '{{json .Config.Labels}}' demo07
docker history --no-trunc demo07          # har qatlam qaysi buyruqdan paydo bo'lgan
```

### Sirni to'g'ri usulda uzatish (BuildKit secret)
```dockerfile
RUN --mount=type=secret,id=dbpw  cat /run/secrets/dbpw > /dev/null   # fayl faqat shu RUN vaqtida bor
```
```bash
docker build --secret id=dbpw,src=./dbpw.txt -t safe .
docker history --no-trunc safe    # parol yo'q
```
Ishlash vaqtidagi sirlar uchun esa compose `secrets:` (17-modul) yoki orkestrator secret'lari ishlatiladi.

## 🎯 Vazifalar
1. `app/Dockerfile` yoz (`alpine:3.20`, `show.sh` ni ishga tushiradi). Uni `--build-arg APP_VERSION=2.0.0` bilan `bc07/app:2.0.0` qilib build qil. Konteyner ichida `APP_VERSION=2.0.0` bo'lsin, label `org.opencontainers.image.version=2.0.0` bo'lsin.
2. Imijdagi standart qiymat `APP_ENV=dev` bo'lsin. Imijni **qayta build qilmasdan**, `bc07-prod` konteynerini `APP_ENV=prod` bilan ishga tushir.
3. `./bootcamp.sh start 07` bilan `bc07/leaky` imijini yarat. Uning Dockerfile'i (`leaky/`) parolni "o'chirib tashlagan". Shunga qaramay parolni imijning o'zidan top va `LEAKED_PASSWORD=` ga yoz.

## 🧠 O'zingni tekshir
1. Nega `RUN ... && rm secret.txt` sirni yashirmaydi? Qatlamlar haqida o'ylab ko'r.
2. `docker inspect` qilgan odam konteynerning `-e DB_PASSWORD=...` qiymatini ko'ra oladimi?
3. Bitta imijni dev va prod uchun ishlatishning afzalligi nima?

## ✅ Topshirish
`./bootcamp.sh verify 07`
