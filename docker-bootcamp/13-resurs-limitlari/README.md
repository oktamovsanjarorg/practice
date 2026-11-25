# 13 · Resurs limitlari (cgroups)

**Bitta g'oya:** limit berilmagan konteyner host'ning **butun** RAM va CPU'sini ishlatishi mumkin. cgroups chegara qo'yadi: RAM chegarasidan oshgan jarayonni yadro **OOM killer** bilan o'ldiradi (exit 137, `OOMKilled: true`). CPU esa o'ldirilmaydi, faqat **sekinlashtiriladi** (throttling).

## Nega bu muhim
Memory leak qilgan bitta konteyner butun serverni, jumladan SSH'ni ham, osib qo'yishi mumkin. Kubernetes'dagi `requests/limits` aynan shu mexanizm ustiga qurilgan.

## Ko'r va takrorla
```bash
docker run -d --name s --memory 64m --cpus 0.5 nginx:alpine
docker stats --no-stream s                             # MEM LIMIT ustuni
docker exec s cat /sys/fs/cgroup/memory.max            # cgroup v2: yadro ko'radigan limit
docker exec s cat /sys/fs/cgroup/cpu.max               # 50000 100000 = 0.5 CPU
docker run --rm --cpus 0.5 alpine sh -c 'timeout 5 sh -c "while :; do :; done"' &
docker stats --no-stream                               # CPU% ~50 atrofida
docker update --memory 128m --memory-swap 128m s       # qayta ishga tushirmasdan o'zgartirish
docker rm -f s
```

## 🎯 Vazifalar
1. `bc13-limited` (`nginx:alpine`) konteynerini **64 MB RAM** va **0.5 CPU** limiti bilan ishga tushir.
2. `bc13-oom` konteynerini **32 MB** limit bilan ishga tushir. U 200 MB xotira egallashga urinsin (maslahat: `head -c 200m /dev/zero | tail`). Natijada yadro uni o'ldirsin. Konteynerni o'chirma.
3. `bc13-limited` ni **o'chirmasdan va qayta ishga tushirmasdan** uning RAM limitini **128 MB** ga ko'tar.

## 🧠 O'zingni tekshir
1. Exit 137: bu OOM'mi yoki `docker stop` dan keyingi SIGKILL? Ikkalasini qanday farqlaysan?
2. CPU limitidan oshgan konteyner nega o'lmaydi, RAM limitidan oshgani esa o'ladi?
3. JVM yoki Node ilovasiga konteyner limiti haqida aytish kerakmi? (Kalit so'zlar: `-Xmx`, `--max-old-space-size`.)

## ✅ Topshirish
`./bootcamp.sh verify 13`
