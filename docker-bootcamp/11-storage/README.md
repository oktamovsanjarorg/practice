# 11 · Storage: volume, bind mount, backup

**Bitta g'oya:** konteynerning yoziladigan qatlami u bilan birga **o'ladi**. Saqlanishi kerak bo'lgan hamma narsa konteynerdan **tashqarida** turishi kerak:

| Tur | Sintaksis | Qachon |
|---|---|---|
| Named volume | `-v pgdata:/var/lib/postgresql/data` | Production ma'lumotlari (Docker boshqaradi) |
| Bind mount | `-v "$PWD"/src:/app` | Development: host'dagi kodni jonli ulash |
| tmpfs | `--tmpfs /tmp` | Vaqtinchalik, faqat RAM'da |

## Nega bu muhim
`docker rm` bilan bazani yo'qotish oddiy narsa. Backup qila olmagan DevOps esa hali DevOps emas. Volume'ni backup qilish usuli har joyda bir xil: volume'ni va host papkasini ulagan vaqtinchalik konteyner ochib, `tar` qilasan.

## Ko'r va takrorla
```bash
docker run --rm alpine sh -c 'echo salom > /x.txt'; docker run --rm alpine cat /x.txt   # yo'q!
docker volume create demo
docker run --rm -v demo:/data alpine sh -c 'echo saqlandi > /data/x.txt'
docker run --rm -v demo:/data alpine cat /data/x.txt        # bor!
docker volume inspect demo                                  # Mountpoint: host'da qayerda
docker run --rm -v "$PWD":/host alpine ls /host             # bind mount
docker run --rm -v "$PWD":/host alpine touch /host/root-fayl && ls -l root-fayl   # egasi kim? Nega?
sudo rm root-fayl; docker volume rm demo
```
**Bind mount tuzog'i:** konteyner ichidagi uid 0 host'da ham uid 0. Root yaratgan fayllar host'da root'ga tegishli bo'lib qoladi. Shuning uchun `--user "$(id -u):$(id -g)"` ishlatiladi.

## 🎯 Vazifalar
1. `bc11-data` named volume yarat. Bir konteyner orqali unga `kundalik.txt` faylini yoz, ichida `BOOTCAMP-11` matni bo'lsin. Konteynerni o'chirib tashla: fayl volume'da qolishi kerak.
2. `bc11-data` ni shu modul papkasidagi `backup/bc11-data.tar.gz` ga backup qil. Fayl sening user'ingga tegishli bo'lsin, root'ga emas.
3. Backup'ni yangi `bc11-restore` volume'iga tikla.

## 🧠 O'zingni tekshir
1. Postgres konteyneri volume'siz ishlayapti. `docker compose down` dan keyin nima bo'ladi? `docker restart` dan keyin-chi?
2. Ishlab turgan bazaning volume'ini `tar` qilish nega xavfli? To'g'ri usuli qanday? (`pg_dump`)
3. `docker volume prune` nimani o'chiradi?

## ✅ Topshirish
`./bootcamp.sh verify 11`
