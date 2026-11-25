# 03 · Ichkariga qarash (konteyner tergovi)

**Bitta g'oya:** konteyner qora quti emas. To'rtta asbob bilan uning ichidagi hamma narsani ko'ra olasan:

| Savol | Asbob |
|---|---|
| U nima deyapti? | `docker logs` |
| Ichida nima bor? | `docker exec`, `docker cp` |
| Qanday sozlangan? | `docker inspect` |
| Nima bo'lyapti? | `docker events`, `docker stats`, `docker top` |

## Nega bu muhim
Production'da konteyner "ishlamayapti" deb kelishadi. Kim tezroq tergov qilsa, o'sha yaxshi DevOps. Bu modul incident-4 va undan keyingi hamma narsaning asosi.

## Ko'r va takrorla
```bash
docker run -d --name demo -e RANG=yashil nginx:alpine
docker logs demo                     # stdout/stderr
docker logs -f --tail 5 demo         # oxirgi 5 qator va kuzatish (Ctrl+C)
docker exec -it demo sh              # ichkariga kirish (exit bilan chiqasan)
docker exec demo cat /etc/os-release
docker cp demo:/etc/nginx/nginx.conf ./nginx.conf   # konteynerdan host'ga
docker top demo                      # konteyner jarayonlari host ko'zi bilan
docker inspect demo | less           # hammasi (JSON)
docker inspect -f '{{.Config.Env}}' demo                  # Go template bilan faqat keragini olish
docker inspect -f '{{json .NetworkSettings.Networks}}' demo | python3 -m json.tool
docker events --since 10m --filter container=demo         # nima sodir bo'lgan
docker rm -f demo; rm -f nginx.conf
```
**Muhim:** to'xtagan konteynerga `exec` qilib bo'lmaydi, lekin `logs`, `inspect` va `cp` ishlayveradi.

## 🎯 Vazifalar
Avval `./bootcamp.sh start 03`. U ikkita "sirli" konteyner yaratadi.
1. `bc03-mystery` konteyneri ichida `/var/secret/code.txt` fayli bor. Undagi kodni `SECRET_CODE=` ga yoz.
2. `bc03-mystery` ga `MISSION_KEY` muhit o'zgaruvchisi berilgan. Uning qiymatini `MISSION_KEY=` ga yoz. Ichkariga kirmasdan, faqat `inspect` bilan top.
3. `bc03-crashed` ishga tushib, o'lib qolgan. Loglardan **qaysi fayl yetishmagani**ni (`CRASH_FILE=`, to'liq yo'l) va **exit kodi**ni (`CRASH_EXIT=`) aniqla.

## 🧠 O'zingni tekshir
1. Ilova loglarni faylga yozsa, `docker logs` ularni ko'rsatadimi? Konteyner ilovalari nega stdout'ga yozishi kerak?
2. To'xtagan konteynerdan faylni qanday olasan?
3. `docker exec` yangi konteyner yaratadimi yoki mavjudining ichida jarayon ochadimi?

## ✅ Topshirish
`./bootcamp.sh verify 03`
