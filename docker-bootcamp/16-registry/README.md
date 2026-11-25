# 16 · Registry: tag va digest

**Bitta g'oya:** registry bu imijlar uchun "GitHub". `docker push` qatlamlarni va manifestni yuklaydi, `docker pull` ularni oladi. Imij nomi to'liq ko'rinishda `registry/namespace/repo:tag` bo'ladi. `nginx` aslida `docker.io/library/nginx:latest`. Tag **o'zgaruvchan**, digest esa **o'zgarmas**.

## Nega bu muhim
CI/CD pipeline'ning asosiy ishi imijni qurib, registry'ga push qilish. Server esa uni pull qiladi. Keyingi bosqichdagi GitHub Actions, ECR va Kubernetes shu modul ustiga quriladi.

## Ko'r va takrorla
```bash
docker run -d --name reg -p 5000:5000 registry:2
docker tag alpine:3.20 localhost:5000/demo/alpine:3.20
docker push localhost:5000/demo/alpine:3.20          # nima yuklandi? "Pushed" va "Layer already exists"
curl -s localhost:5000/v2/_catalog                   # registry HTTP API
curl -s localhost:5000/v2/demo/alpine/tags/list
docker image ls --digests localhost:5000/demo/alpine
docker rm -f reg
```
`localhost` registry'lari uchun HTTPS shart emas. Boshqa host bo'lsa, HTTPS yoki `insecure-registries` sozlamasi kerak.

Real dunyoda: Docker Hub, GHCR (`ghcr.io`), AWS ECR, GitLab Registry. Ularga `docker login` qilasan.

## 🎯 Vazifalar
1. `bc16-registry` (`registry:2`) ni host'ning **5016** portida ishga tushir. Ma'lumotlar `bc16-registry-data` named volume'ida (`/var/lib/registry`) saqlansin, server qayta yonganda registry ham yonsin.
2. `alpine:3.20` ni registry'ga ikki tag bilan push qil: `localhost:5016/bootcamp/alpine:3.20` va `localhost:5016/bootcamp/alpine:stable`.
3. Local'dagi `localhost:5016/bootcamp/alpine` imijlarini o'chir va imijni **digest bo'yicha** qayta pull qil. O'sha digestni `DIGEST=` ga yoz.
   ⚠️ **Tuzoq:** digestni **registry'ning o'zidan** ol (`docker push` chiqishi yoki `curl -sI -H 'Accept: application/vnd.oci.image.manifest.v1+json' localhost:5016/v2/bootcamp/alpine/manifests/3.20`). Lokal `docker image ls --digests` boshqa digest ko'rsatishi mumkin. Nega shunday ekanini 🧠 3-savolda tushuntirasan.

## 🧠 O'zingni tekshir
1. `latest` tag nega xavfli? CI'da imijga qanday tag berish to'g'ri? (Git SHA, semver.)
2. Bir xil asosga ega 2 ta imij push qilinganda, umumiy qatlamlar ikki marta yuklanadimi?
3. Push paytida Docker "Not all multiplatform-content is present and only the available single-platform image was pushed" deb yozdi va lokal digest registry'dagidan farq qildi. Nega? (Kalit so'zlar: image index / manifest list, platforma.)
4. `docker push` "denied: requested access to the resource is denied" xatosini berdi. 3 ta sababini ayt.

## ✅ Topshirish
`./bootcamp.sh verify 16`
