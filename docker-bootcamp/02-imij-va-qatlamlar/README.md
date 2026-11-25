# 02 · Imij va qatlamlar

**Bitta g'oya:** imij bu o'zgarmas qatlamlar ustma-ust taxlangan to'plam. Tag (`nginx:alpine`) esa shu to'plamga yopishtirilgan, ko'chib yuradigan yorliq. Imijni haqiqatan aniqlaydigan narsa uning **digest**i (`sha256:...`).

## Nega bu muhim
Bugun `nginx:alpine` bitta imijni ko'rsatadi, ertaga boshqasini. Production'da "kecha ishlagan edi, bugun buzildi" degan holatning eng ko'p uchraydigan sababi shu. Qatlamlarni tushunsang, imij hajmi, kesh va xavfsizlik ham tushunarli bo'ladi.

## Mental model
```
nginx:alpine ──► sha256:abc... (manifest)
                   ├── layer 4: nginx config   (bir necha KB)
                   ├── layer 3: nginx binary   (bir necha MB)
                   ├── layer 2: ...
                   └── layer 1: alpine rootfs  (~3.5 MB)
Konteyner = shu qatlamlar (faqat o'qish) + ustida yupqa yoziladigan qatlam
```

## Ko'r va takrorla
```bash
docker pull nginx:alpine
docker image ls nginx
docker image history nginx:alpine                       # har bir qatlam qaysi buyruqdan paydo bo'lgan
docker image inspect -f '{{json .RootFS.Layers}}' nginx:alpine
docker image inspect -f '{{json .RepoDigests}}' nginx:alpine
docker tag nginx:alpine mening/nginx:test               # yangi yorliq, nusxa EMAS
docker image ls --no-trunc | grep -E 'nginx'            # IMAGE ID bir xil!
docker rmi mening/nginx:test                            # faqat yorliq o'chadi
docker pull nginx@sha256:<digest>                       # digest bo'yicha olish: doim aynan bitta imij
```

## 🎯 Vazifalar
1. `nginx:alpine` ni pull qil va unga `bc02/nginx:v1` tagini ber.
2. `nginx:alpine` imijida nechta qatlam (`RootFS.Layers`) borligini `javoblar.txt` ga `LAYERS=` qilib yoz.
3. `nginx:alpine` ning repo digestini (`sha256:...` qismini) `DIGEST=` qilib yoz.

## 🧠 O'zingni tekshir
1. `docker tag` disk hajmini oshiradimi? Nega?
2. Bir serverda `nginx:alpine` asosidagi 10 ta har xil imij bor. Alpine qatlami diskda necha marta saqlanadi?
3. CI/CD da nega `FROM python:3.12` emas, `FROM python:3.12@sha256:...` yozishadi?

## ✅ Topshirish
`./bootcamp.sh verify 02`
