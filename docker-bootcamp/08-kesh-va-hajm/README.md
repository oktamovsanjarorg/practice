# 08 · Kesh va qatlamlar tartibi

**Bitta g'oya:** har bir `RUN`, `COPY` va `ADD` bitta qatlam hosil qiladi va keshlanadi. Bitta qatlam o'zgarsa, undan **keyingi hamma qatlamlar** qayta quriladi. Qatlam esa faqat ustiga qo'shiladi: keyingi qatlamda faylni o'chirsang, u avvalgi qatlamda baribir qoladi.

## Nega bu muhim
To'g'ri tartib bilan build 5 daqiqa emas, 5 soniya oladi. CI'da bu kuniga soatlab vaqtni tejaydi. Noto'g'ri `rm` esa imijni ko'p yuz MB ga shishirib yuboradi.

## Mental model
```
Dockerfile.slow                    To'g'ri tartib
COPY . .           ← kod o'zgardi  COPY deps.txt install-deps.sh .
RUN install (15s)  ← qayta!        RUN install (15s)  ← KESHDAN ✓
                                   COPY main.sh .     ← faqat shu qayta
```
```
Dockerfile.fat:  [60MB fayl yaratildi] → [natija] → [rm: "o'chirildi" belgisi]   = 68 MB
Bitta RUN ichida: [yaratish && hisoblash && rm]                                 = 8 MB
```

## Ko'r va takrorla
```bash
cd app
docker build -f Dockerfile.slow -t demo08 .        # ~15s
echo "# o'zgarish" >> main.sh
docker build -f Dockerfile.slow -t demo08 .        # yana ~15s! Nega?
git checkout main.sh                                 # o'zgarishni qaytar
docker build -f Dockerfile.fat -t demo08fat .
docker image ls demo08fat                            # hajm
docker history demo08fat                             # qaysi qatlam katta?
docker rmi demo08 demo08fat
```

## 🎯 Vazifalar
1. `app/Dockerfile` yoz. U xuddi `Dockerfile.slow` bajargan ishni qilsin, lekin `main.sh` o'zgarganda qayta build **8 soniyadan kam** davom etsin. `verify` buni o'zi o'lchaydi.
2. `app/Dockerfile.thin` yoz. U `Dockerfile.fat` bilan bir xil natija bersin (`/data/result.txt`), lekin imij hajmi **20 MB dan kichik** bo'lsin. `bc08/thin` qilib build qil.
3. `app/.dockerignore` qo'sh: `Dockerfile*` context'ga tushmasin. Shunda Dockerfile'ni tahrirlash `COPY . .` keshini buzmaydi.

## 🧠 O'zingni tekshir
1. `apt-get update` va `apt-get install` ni nega bitta `RUN` ga yozish kerak? (Ikki sabab bor: hajm va eskirgan kesh.)
2. Node loyihasida `COPY package*.json` → `RUN npm ci` → `COPY . .` tartibini tushuntir.
3. `docker build --no-cache` qachon kerak?

## ✅ Topshirish
`./bootcamp.sh verify 08` (birinchi tekshiruv ~20 soniya oladi)
