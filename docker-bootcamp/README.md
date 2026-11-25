# 🐳 Docker Bootcamp: Soddadan Murakkabga

> **Maqsad:** bootcampni tugatganingda "Docker'ni bilmayman" deyishga hech qanday asos qolmasin.
> Bu yerda faqat buyruqni yodlash yetmaydi. Har bir modul natijasini `verify.sh` haqiqiy Docker holatiga qarab tekshiradi.

## Qoidalar

1. **Bir vaqtda bitta modul.** Har modulda bitta g'oya va ko'pi bilan 3 ta vazifa bor.
2. **Avval o'qi, keyin yoz.** README dagi "Ko'r va takrorla" qismini qo'lda ter, nusxalama.
3. **Xato bu dars.** `verify` o'tmasa, 💡 maslahatni o'qi. Yechimni Google'dan emas, `docker inspect`, `docker logs` va `--help` dan qidir.
4. **🧠 savollarga ovoz chiqarib javob ber.** Tushuntira olmasang, demak hali bilmaysan.
5. Har modul tugagach `./bootcamp.sh clean NN` qilib tozala.

## Buyruqlar

```bash
./bootcamp.sh list        # modullar va holat
./bootcamp.sh next        # navbatdagi modul
./bootcamp.sh start 03    # modul muhitini tayyorlash (kerak bo'lsa)
./bootcamp.sh verify 03   # natijani tekshirish
./bootcamp.sh clean 03    # tozalash
```

Har modul resurslari `bcNN` prefiksi bilan nomlanadi (`bc03-mystery`, `bc09/slim`). Shuning uchun boshqa konteynerlaringga tegmaydi.

## Xarita

| Daraja | Modul | Bitta g'oya |
|---|---|---|
| **1 · Poydevor** | 01 Konteyner bu jarayon | Konteyner VM emas, izolyatsiyalangan Linux jarayoni |
| | 02 Imij va qatlamlar | Imij = o'zgarmas qatlamlar to'plami, tag esa ko'rsatkich |
| | 03 Ichkariga qarash | `logs`, `exec`, `inspect`, `cp` bilan konteynerni tergov qilish |
| | 04 Hayot sikli va signallar | `stop` vs `kill`, exit kodlari, restart siyosatlari |
| **2 · O'z imijing** | 05 Birinchi Dockerfile | Build context va `.dockerignore` |
| | 06 CMD, ENTRYPOINT va PID 1 | Exec form, signal va graceful shutdown |
| | 07 ENV, ARG va sirlar | Build vaqti vs ishlash vaqti, sirlar qanday sizib chiqadi |
| | 08 Kesh va qatlamlar tartibi | Tez build va kichik imij |
| | 09 Multi-stage build | 800 MB → 10 MB |
| | 10 Xavfsiz imij | Non-root, HEALTHCHECK, read-only, capabilities |
| **3 · Ma'lumot, tarmoq, resurs** | 11 Storage | Volume, bind mount, backup/restore |
| | 12 Tarmoq | Embedded DNS, port publishing, `0.0.0.0` tuzog'i |
| | 13 Resurs limitlari | cgroups, OOMKilled, `docker update` |
| **4 · Compose** | 14 Compose asoslari | Ko'p servisli ilovani bitta faylda boshqarish |
| | 15 Compose production | Healthcheck, `depends_on`, restart, persistentlik |
| **5 · Real dunyo** | 16 Registry | Push/pull, tag vs digest |
| | 17 Capstone | Nginx + API + PostgreSQL production darajasida |
| | 18 Yakuniy imtihon | 5 ta yashirin nosozlikni topib tuzatish + intervyu savollari |

## "Docker'ni bilaman" mezoni 🏆

- [ ] 01–18 modullar `verify` dan o'tgan (`./bootcamp.sh list` hammasi ✅)
- [ ] `../incident-4` tuzatilgan va smoke testlar o'tgan
- [ ] `18-yakuniy-imtihon/intervyu-savollari.md` dagi savollarning kamida 90% iga yozmasdan, og'zaki javob bera olasan
- [ ] Capstone loyihani bo'sh papkadan, README ga qaramasdan 1 soat ichida qayta qura olasan

## Talablar

Docker Engine 24+ va Compose v2, internet (imijlarni pull qilish uchun), `curl`.
