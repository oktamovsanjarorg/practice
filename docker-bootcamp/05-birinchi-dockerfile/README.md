# 05 · Birinchi Dockerfile va build context

**Bitta g'oya:** `docker build .` dagi nuqta bu **build context**. Docker shu papkadagi hamma narsani daemon'ga yuboradi. `COPY` faqat shu context ichidan ola oladi. `.dockerignore` esa context'ga nima kirmasligini belgilaydi.

## Nega bu muhim
`COPY . .` qilib `.git`, `.env` va tokenlarni imijga solib yuborish real hayotda eng ko'p uchraydigan xavfsizlik xatolaridan biri. Imij registry'ga chiqqach, uni pull qilgan har kim sirni o'qiy oladi.

## Asosiy direktivalar
```dockerfile
FROM python:3.12-alpine        # qaysi imij ustiga quramiz
WORKDIR /app                   # keyingi buyruqlar shu papkada (yo'q bo'lsa yaratadi)
COPY server.py .               # context → imij
RUN python -m py_compile server.py   # BUILD vaqtida bajariladi va qatlam yaratadi
EXPOSE 8000                    # faqat hujjat: portni ochmaydi!
CMD ["python", "server.py"]    # konteyner ISHGA TUSHGANDA bajariladi
```
`COPY` va `ADD` farqi: `ADD` URL'dan yuklaydi va tar'ni avtomatik ochadi. Bu kutilmagan natija beradi, shuning uchun doim `COPY` ishlat.

## Ko'r va takrorla
```bash
cd app
docker build -t demo05 .                       # natijadagi "transferring context" hajmiga qara
docker run --rm demo05 ls -la /app             # imij ichida nima bor? (CMD o'rniga ls)
docker run -d --name d05 -p 9005:8000 demo05
curl localhost:9005
docker rm -f d05; docker rmi demo05
```

## 🎯 Vazifalar
1. `app/Dockerfile` yoz (`python:3.12-alpine` asosida) va `bc05/app:v1` nomi bilan build qil.
2. Undan `bc05-app` konteynerini ishga tushir. U host'ning **8085** portida javob bersin.
3. `app/.dockerignore` yoz. `.secret-token`, `tests/`, `docs/` va `Dockerfile` imijga tushmasin. `COPY . .` ishlatsang ham sir kirmasligi kerak. Qayta build qil.

## 🧠 O'zingni tekshir
1. `EXPOSE 8000` yozilgan, lekin `-p` berilmagan. Host'dan ulanish mumkinmi?
2. `RUN` va `CMD` farqini bitta misol bilan tushuntir.
3. `.dockerignore` faqat xavfsizlik uchunmi? Yana qanday foydasi bor?

## ✅ Topshirish
`./bootcamp.sh verify 05`
