# 06 · CMD, ENTRYPOINT va PID 1

**Bitta g'oya:** **shell form** (`CMD python app.py`) ilovangni `/bin/sh -c` ichiga o'raydi. Natijada PID 1 bo'lib `sh` qoladi va u SIGTERM'ni ilovaga uzatmaydi. **Exec form** (`CMD ["python", "app.py"]`) esa ilovaning o'zini PID 1 qiladi.

## Nega bu muhim
04-modulda ko'rding: signalni eshitmagan konteyner 10 soniyada SIGKILL bilan o'ladi. Ilovang graceful shutdown kodini yozgan bo'lsang ham, noto'g'ri `CMD` hammasini bekor qiladi.

## ENTRYPOINT va CMD
| | Vazifasi | `docker run img X` da |
|---|---|---|
| `ENTRYPOINT` | Asosiy dastur, ya'ni "fe'l" | o'zgarmaydi (faqat `--entrypoint` bilan) |
| `CMD` | Standart argumentlar | `X` bilan **almashtiriladi** |

```dockerfile
ENTRYPOINT ["python", "worker.py"]
CMD ["--name", "dunyo"]
# docker run img              → python worker.py --name dunyo
# docker run img --name Ali   → python worker.py --name Ali
```

## Ko'r va takrorla
```bash
cd app
docker build -f Dockerfile.bad -t demo06 .
docker run -d --name d06 demo06
docker exec d06 ps                  # PID 1 kim? sh mi, python mi?
time docker stop d06                # necha soniya?
docker logs d06                     # GRACEFUL-SHUTDOWN bormi?
docker inspect -f '{{json .Config.Cmd}}' demo06    # shell form aslida nimaga aylangan?
docker rm -f d06; docker rmi demo06
```

## 🎯 Vazifalar
1. `app/Dockerfile` yoz va `bc06/worker:v1` ni build qil. Unda `ENTRYPOINT` (dastur) va `CMD` (standart `--name dunyo`) alohida bo'lsin, ikkalasi ham exec formda.
2. Natija: `docker stop` 3 soniyadan kam vaqt olsin va loglarda `GRACEFUL-SHUTDOWN` chiqsin.
3. `docker run --rm bc06/worker:v1 --name Sanjar` buyrug'i `Salom, Sanjar!` chiqarsin. Dockerfile'ni shunga moslab yozgan bo'lsang, bu o'z-o'zidan ishlaydi.

## 🧠 O'zingni tekshir
1. Ilovani ishga tushirishdan oldin shell skript kerak bo'lsa (masalan, migratsiya), PID 1 muammosini qanday hal qilasan? (Kalit so'z: `exec "$@"`.)
2. `docker run img sh` yozilganda, `ENTRYPOINT ["python","worker.py"]` bo'lsa nima bo'ladi?
3. `--init` va exec form bir xil muammoni hal qiladimi? Farqi nima?

## ✅ Topshirish
`./bootcamp.sh verify 06`
