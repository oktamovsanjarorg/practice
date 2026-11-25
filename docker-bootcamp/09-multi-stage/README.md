# 09 · Multi-stage build

**Bitta g'oya:** kodni **qurish** uchun kerak bo'lgan narsalar (kompilyator, kutubxonalar, ~800 MB) uni **ishlatish** uchun kerak emas. Multi-stage build birinchi bosqichda qurib, yakuniy imijga faqat natijani (binarni) olib o'tadi.

## Nega bu muhim
Kichik imij tezroq pull bo'ladi, tezroq scale qiladi va unda hujum uchun joy kam: shell, paket menejeri, kompilyator yo'q. Xavfsizlik skanerlari ham ancha kam zaiflik topadi.

## Shakl
```dockerfile
FROM golang:1.23-alpine AS builder     # 1-bosqich: nomi bor
WORKDIR /src
COPY go.mod ./
COPY *.go ./
RUN CGO_ENABLED=0 go build -o /out/app .    # statik binar: hech qanday .so ga bog'liq emas

FROM scratch                            # 2-bosqich: BO'SH imij (0 bayt)
COPY --from=builder /out/app /app
ENTRYPOINT ["/app"]
```
Variantlar: `scratch` (bo'sh), `gcr.io/distroless/static` (CA sertifikatlar va non-root user bor), `alpine` (debug uchun shell bor).
`CGO_ENABLED=0` nega kerak: scratch ichida `libc` yo'q. CGO bilan qurilgan binar shu sababli "not found" deb ishga tushmaydi.

## Ko'r va takrorla
```bash
docker build --target builder -t demo09b app    # faqat 1-bosqichgacha build qilish
docker run --rm demo09b go version
docker rmi demo09b
```

## 🎯 Vazifalar
1. `app/Dockerfile.single` yoz: `golang:1.23-alpine` asosida bitta bosqichda qur va ishga tushir. `bc09/fat` deb tag ber. Hajmini `FAT_MB=` ga yoz.
2. `app/Dockerfile` yoz (multi-stage, yakuniy bosqich `scratch`). `bc09/slim` deb tag ber, hajmi **< 20 MB** bo'lsin. `bc09-slim` konteyneri host'ning **8809** portida javob bersin.
3. `bc09/slim` ichida shell ham, `go` ham bo'lmasligi kerak. Shunday ekan, konteyner ichiga qanday "kirib" debug qilasan? Bir usulini sinab ko'r: `docker run --rm --network container:bc09-slim nicolaka/netshoot curl -s localhost:8080` (yoki `alpine` + `wget`). Natija qatorini `SIDECAR_OUTPUT=` ga yoz.

## 🧠 O'zingni tekshir
1. `scratch` imijda xato bo'lsa, `docker exec -it ... sh` ishlamaydi. Debug uchun nima qilasan? (3-vazifa va `docker debug`.)
2. Python yoki Node ilovasida multi-stage qanday foyda beradi? (Kalit so'zlar: build-deps, venv, `npm ci` + `npm run build`.)
3. `COPY --from=nginx:alpine /etc/nginx/nginx.conf .` ishlaydimi?

## ✅ Topshirish
`./bootcamp.sh verify 09`
