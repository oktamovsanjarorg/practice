# 10 · Xavfsiz imij

**Bitta g'oya:** konteyner ichidagi `root` cheklangan bo'lsa ham, baribir root. Ilova buzilsa, hujumchi qo'lida qancha kam huquq qolsa, shuncha yaxshi. Himoya to'rt qavat bo'ladi: **non-root user**, **read-only fayl tizimi**, **capabilities'ni olib tashlash** va **no-new-privileges**. HEALTHCHECK esa Docker'ga ilova faqat tirikmi emas, **sog'mi** ekanini aytadi.

## Nega bu muhim
Konteynerdan chiqib ketish (container escape) zaifliklarining ko'pchiligi root huquqini talab qiladi. Kubernetes'da `runAsNonRoot`, `readOnlyRootFilesystem` va `drop: [ALL]` standart talablar. Bu modul ularning Docker'dagi aynan o'zi.

## Qurollar
```dockerfile
RUN addgroup -S app && adduser -S -G app -u 10001 app   # alpine
USER app                                               # bundan keyingi hamma narsa shu user bilan
HEALTHCHECK --interval=5s --timeout=2s --start-period=3s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8000/health || exit 1
```
```bash
docker run -d --read-only --tmpfs /tmp \
  --cap-drop ALL --security-opt no-new-privileges \
  --name x img
docker ps                                  # STATUS: (healthy) / (unhealthy) / (health: starting)
docker inspect -f '{{json .State.Health}}' x | python3 -m json.tool
```

## Ko'r va takrorla
```bash
docker run --rm alpine id                        # uid=0(root)
docker run --rm --user 1000:1000 alpine id       # uid=1000
docker run --rm --read-only alpine touch /x      # Read-only file system
docker run --rm alpine sh -c 'grep Cap /proc/self/status'
docker run --rm --cap-drop ALL alpine sh -c 'grep Cap /proc/self/status'   # CapEff: 0000...
docker run --rm --cap-drop ALL alpine chown nobody /tmp                    # Operation not permitted
```

## 🎯 Vazifalar
1. `app/Dockerfile` yoz (`python:3.12-alpine`) va `bc10/app` deb build qil. Ilova **root bo'lmagan** user bilan ishlasin.
2. Dockerfile'ga `HEALTHCHECK` qo'sh. U `/health` ni tekshirsin. Imijda `curl` yo'q, lekin busybox `wget` yoki python bor. `bc10-app` konteyneri `healthy` holatiga o'tsin.
3. `bc10-hard` konteynerini ishga tushir: read-only root FS, barcha capabilities olib tashlangan, `no-new-privileges` yoqilgan. U ham `healthy` bo'lsin.

## 🧠 O'zingni tekshir
1. Non-root user 80-portda tinglay oladimi? Nega? Konteynerda bu muammo qanday hal qilinadi?
2. Konteyner `unhealthy` bo'lsa, Docker uni o'zi qayta ishga tushiradimi? Kubernetes-chi? (Kalit so'zlar: liveness/readiness.)
3. Read-only konteynerda ilova vaqtinchalik fayl yozishi kerak bo'lsa, nima qilasan?

## ✅ Topshirish
`./bootcamp.sh verify 10`
