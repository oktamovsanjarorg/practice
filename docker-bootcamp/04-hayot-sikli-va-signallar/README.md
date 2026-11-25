# 04 · Hayot sikli va signallar

**Bitta g'oya:** `docker stop` konteynerni "o'chirmaydi". U PID 1 ga **SIGTERM** yuboradi va 10 soniya kutadi. Shu vaqt ichida jarayon o'zi chiqmasa, **SIGKILL** bilan majburan o'ldiradi. Exit kod nima bo'lganini aytib beradi.

## Nega bu muhim
Agar ilova SIGTERM'ni eshitmasa, har deploy 10 soniya kechikadi, ochiq so'rovlar uziladi va ma'lumot yarim yozilib qoladi. Exit kodlarni bilsang, "nega o'ldi?" degan savolga 5 soniyada javob topasan.

## Exit kodlar jadvali (yodla!)
| Kod | Ma'nosi |
|---|---|
| `0` | O'zi chiroyli chiqdi |
| `1`, `2`, ... | Ilova xatosi |
| `125` | Docker'ning o'zi ishga tushira olmadi (noto'g'ri flag) |
| `126` / `127` | Buyruq bajarilmaydi / topilmadi |
| `137` | 128 + 9 = **SIGKILL** (stop'dan keyin 10 s o'tdi yoki OOM) |
| `143` | 128 + 15 = **SIGTERM** bilan chiqdi |

## PID 1 qoidasi
Linux'da PID 1 uchun signalning standart harakati ishlamaydi. Agar jarayon SIGTERM uchun maxsus handler o'rnatmagan bo'lsa, signal shunchaki **e'tiborsiz qoladi**. `sleep` handler o'rnatmaydi, shuning uchun konteynerda PID 1 bo'lsa, SIGTERM'ga quloq solmaydi. `--init` flagi PID 1 o'rniga kichik `tini` jarayonini qo'yadi. U signallarni bolasiga uzatadi.

## Ko'r va takrorla
```bash
docker run -d --name a alpine sleep 300
time docker stop a                 # ~10 soniya. Nega?
docker inspect -f '{{.State.ExitCode}}' a
docker run -d --name b --init alpine sleep 300
docker exec b ps                   # PID 1 endi kim? sleep qaysi PID?
time docker stop b                 # bir zumda
docker rm -f a b

# Restart siyosatlari: no | on-failure[:N] | always | unless-stopped
docker run -d --name c --restart on-failure:2 alpine sh -c 'echo urinish; exit 1'
sleep 10; docker inspect -f '{{.RestartCount}} {{.State.Status}}' c
docker logs c                      # necha marta "urinish"?
docker rm -f c
```

## 🎯 Vazifalar
1. `bc04-slow` (`alpine sleep 300`) va `bc04-fast` (xuddi shunday, lekin `--init` bilan) konteynerlarini yarat. Ikkalasini ham `docker stop` bilan to'xtat. O'chirma. Exit kodlar 137 va 143 bo'lishi kerak.
2. `bc04-crashloop` yarat: `alpine sh -c 'exit 1'`. Docker uni roppa-rosa **3 marta** qayta ishga tushirsin va keyin to'xtasin.
3. `bc04-web` (`nginx:alpine`) ni shunday siyosat bilan ishga tushirki, server qayta yonganda u ham qayta yonsin. Lekin sen qo'lda `docker stop` qilsang, qayta yonmasin.

## 🧠 O'zingni tekshir
1. `docker stop` va `docker kill` farqi nima? Qaysi biri bazaga zarar yetkazishi mumkin?
2. Konteyner 137 kodi bilan o'ldi. Ikki xil sababini ayt. Qaysi biri ekanini qanday farqlaysan?
3. `always` va `unless-stopped` farqi nima?

## ✅ Topshirish
`./bootcamp.sh verify 04`
