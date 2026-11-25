# 15 · Compose production darajasida

**Bitta g'oya:** `depends_on: [db]` faqat db konteyneri **ishga tushishini** kutadi, u **tayyor bo'lishini** emas. Production compose fayl uchta savolga javob berishi kerak: servis qachon **tayyor** (healthcheck), nimani **kutadi** (`condition: service_healthy`) va yiqilsa **nima bo'ladi** (`restart`).

## Nega bu muhim
"Lokal kompyuterda ishlaydi, serverda birinchi marta ishga tushganda API yiqiladi" degan muammo aynan shu: Postgres 3 soniyada tayyor bo'ladi, API esa 1 soniyada ulanishga urinadi. Bu modul incident-4 ning kaliti.

## Shakl
```yaml
services:
  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_DB: notes
      POSTGRES_USER: notes
      POSTGRES_PASSWORD: notes-dev-pass   # dev uchun. 17-modulda secrets bilan almashtiramiz
    volumes:
      - pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U notes -d notes"]
      interval: 3s
      timeout: 3s
      retries: 10
  api:
    depends_on:
      db:
        condition: service_healthy
    restart: unless-stopped
    healthcheck: ...
```
```bash
docker compose up -d --wait        # hamma servis healthy bo'lguncha kutadi (CI uchun ideal)
docker compose ps                  # STATUS ustunida (healthy)
```

## Ilova haqida (`api/app.py`)
Muhit o'zgaruvchilari: `DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`. Port: 8000.
Endpointlar: `GET /health`, `GET /notes`, `POST /notes?text=...`, `GET /crash` (jarayonni o'ldiradi).
Kutubxona: `requirements.txt` (`pip install -r requirements.txt`).

## 🎯 Vazifalar
1. `api/Dockerfile` va `compose.yaml` yoz (`name: bc15`). API host'ning **8815** portida bo'lsin. `db` da healthcheck bo'lsin, `api` esa db **healthy** bo'lguncha kutsin. Bo'sh holatdan `docker compose up -d` birinchi urinishdayoq ishlashi kerak.
2. `api` ga ham healthcheck qo'sh (`/health`) va restart siyosatini ber. `/crash` chaqirilgandan keyin API o'zi qayta tirilib, `healthy` holatga qaytsin.
3. Eslatmalar Postgres named volume'ida saqlansin: `down` + `up` dan keyin ham qolsin.

## 🧠 O'zingni tekshir
1. Healthcheck bo'lmasa, API'ni bazani kutishga qanday majburlash mumkin? (Ilovada retry qilish ham yaxshi amaliyot. Nega?)
2. `restart: always` qo'yilgan servis healthcheck'dan o'tmasa, Docker uni qayta ishga tushiradimi?
3. Postgres image'ining `POSTGRES_PASSWORD` qiymatini volume yaratilgandan keyin o'zgartirsang nima bo'ladi?

## ✅ Topshirish
`./bootcamp.sh verify 15` (~1 daqiqa: crash va down/up testlari bor)
