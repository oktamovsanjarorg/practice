# 14 · Compose asoslari

**Bitta g'oya:** shu paytgacha yozgan uzun `docker run` buyruqlaringning hammasi bitta YAML faylga sig'adi. Compose bu **ko'p konteynerli ilovaning deklarativ tavsifi**: servislar, ular uchun avtomatik yaratiladigan tarmoq va volume'lar.

## Nega bu muhim
Local development, CI testlar va kichik production serverlar shu bilan ishlaydi. Compose fayl Kubernetes manifestlariga o'tishdan oldingi tabiiy qadam.

## `docker run` → compose tarjimasi
```bash
docker network create app_default
docker volume create app_data
docker run -d --name api --network app_default -v app_data:/data -e GREETING=salom $(docker build -q ./api)
docker run -d --name web --network app_default -p 8080:80 -v ./nginx/nginx.conf:/etc/nginx/conf.d/default.conf:ro nginx:alpine
```
```yaml
name: app
services:
  api:
    build: ./api
    environment:
      GREETING: ${GREETING:-salom}      # .env fayl yoki shell'dan, bo'lmasa "salom"
    volumes:
      - data:/data
  web:
    image: nginx:alpine
    ports:
      - "8080:80"
    volumes:
      - ./nginx/nginx.conf:/etc/nginx/conf.d/default.conf:ro
volumes:
  data:
```
Tarmoqni yozmasang ham, compose `<project>_default` tarmog'ini yaratadi. Servis nomlari (`api`) esa DNS nomi bo'ladi.

## Kundalik buyruqlar
```bash
docker compose up -d            # yaratish/yangilash (o'zgarganlarnigina)
docker compose up -d --build    # kod o'zgarganda imijni qayta qurish
docker compose ps
docker compose logs -f api
docker compose exec api sh
docker compose config           # interpolatsiyadan keyingi yakuniy YAML: debug uchun oltin
docker compose down             # konteyner + tarmoq o'chadi, VOLUME QOLADI
docker compose down -v          # volume'lar ham o'chadi ⚠️
```

## 🎯 Vazifalar
1. `compose.yaml` yoz (`name: bc14`). `api` servisi `./api` dan build bo'lsin (Dockerfile'ni o'zing yoz). `web` servisi tayyor `nginx/nginx.conf` bilan `api` ga proxy qilsin. Faqat `web` host'ning **8814** portiga chiqsin, `api` tashqariga ochilmasin.
2. Tashriflar hisoblagichi (`/data/count.txt`) named volume'da saqlansin: `docker compose down` + `up` dan keyin ham hisob davom etsin.
3. `GREETING` qiymatini compose faylga qattiq yozma. Uni shu papkadagi `.env` fayldan ol (`GREETING=assalomu alaykum`). Javobda `"greeting": "assalomu alaykum"` chiqsin.

## 🧠 O'zingni tekshir
1. `docker compose down` va `docker compose stop` farqi nima?
2. `api` kodini o'zgartirib `docker compose up -d` qilding, lekin o'zgarish ko'rinmadi. Nega?
3. `.env` fayli va servisdagi `env_file:` farqi nima? (Biri compose faylga, ikkinchisi konteynerga ta'sir qiladi.)

## ✅ Topshirish
`./bootcamp.sh verify 14` (verify `down`/`up` qilib persistentlikni tekshiradi)
