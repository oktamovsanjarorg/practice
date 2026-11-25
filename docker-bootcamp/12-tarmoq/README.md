# 12 · Tarmoq

**Bitta g'oya:** har bir konteynerning **o'z tarmoq namespace'i** bor: o'z IP'si, o'z `localhost`i. O'zing yaratgan bridge tarmoqda Docker **ichki DNS** beradi, ya'ni konteynerlar bir-birini **nomi bilan** topadi. Standart `bridge` tarmoqda esa bu DNS yo'q.

## Nega bu muhim
"Konteyner ichida ishlayapti, tashqaridan ochilmayapti" va "API bazaga ulanmayapti" degan muammolarning 90% shu modulda. Bu muammolar incident-4 da ham bor.

## Mental model
```
 host: 0.0.0.0:8080 ──(-p 8080:80, iptables DNAT)──► konteyner 172.18.0.2:80
                                                       │ konteyner ichidagi 127.0.0.1 = faqat O'ZI
 bc12-net (user-defined bridge, DNS 127.0.0.11)
   ├── api     172.18.0.2   ◄── "api" nomi bilan topiladi
   └── client  172.18.0.3
```
| Driver | Ma'nosi |
|---|---|
| `bridge` | Standart. Izolyatsiyalangan tarmoq va NAT |
| `host` | Host tarmog'ini to'g'ridan-to'g'ri ishlatadi (izolyatsiya yo'q, `-p` kerak emas) |
| `none` | Faqat loopback |
| `overlay` | Bir nechta host orasida (Swarm/K8s) |

## Ko'r va takrorla
```bash
docker run -d --name a nginx:alpine
docker run --rm alpine ping -c1 a                      # bad address: standart bridge'da DNS yo'q
docker network create demo-net
docker network connect demo-net a
docker run --rm --network demo-net alpine ping -c1 a   # ishladi
docker run --rm --network demo-net alpine cat /etc/resolv.conf   # 127.0.0.11
docker run --rm --network none alpine ip addr          # faqat lo
docker run --rm --network host alpine ip addr | head   # host interfeyslari
docker port a; docker network inspect demo-net
docker rm -f a; docker network rm demo-net
```

## 🎯 Vazifalar
1. `bc12-net` tarmog'ini yarat. Unga `bc12-api` (`nginx:alpine`) va `bc12-client` (`alpine sleep infinity`) konteynerlarini ula. `bc12-client` API'ga **nomi orqali** HTTP so'rov yubora olsin.
2. `bc12-private` (`nginx:alpine`) ni host'ning **8812** portiga shunday chiqarki, unga faqat shu kompyuterdan kirish mumkin bo'lsin, tarmoqdagi boshqa mashinalardan emas.
3. `./bootcamp.sh start 12`: `bc12-broken` konteyneri ichida ilova ishlayapti, lekin `curl localhost:8813` ishlamayapti. Sababini top va tuzat. Kodni o'zgartirma (`app/server.py` ni o'qi). Konteynerni to'g'ri sozlama bilan qayta yarat, nomi va porti o'sha qolsin.

## 🧠 O'zingni tekshir
1. Nega konteyner ichidagi ilova `127.0.0.1` da emas, `0.0.0.0` da tinglashi kerak?
2. `-p 8080:80` va `-p 127.0.0.1:8080:80` farqi nima? Bazani qaysi biri bilan ochish kerak?
3. Docker UFW qoidalarini chetlab o'tadi. Nega? (Kalit so'z: iptables DOCKER chain.)

## ✅ Topshirish
`./bootcamp.sh verify 12`
