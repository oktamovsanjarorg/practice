# 🚀 MUTLAQ 0 DAN JUNIOR DEVOPS GACHA: MASTER CHECKLIST & ROADMAP

> **Qo‘llanma:** Ushbu ro‘yxat sizni noldan boshlab real kompaniyalarda ishlay oladigan **Junior DevOps Muhandisi** darajasiga olib chiquvchi to‘liq, atomik va amaliy yo‘l xaritasidir. 
> Har bir mavzu, buyruq yoki tushunchani o‘zlashtirganingiz sari katakchani `- [x]` qilib belgilab boring.

---

## 📑 MUNDARIJA
1. [0-BOSQICH: Kompyuter va Tizim Arxitekturasi (Zero Baseline)](#0-bosqich-kompyuter-va-tizim-arxitekturasi-zero-baseline)
2. [1-BOSQICH: Linux Asoslari va Terminal Navigatsiyasi](#1-bosqich-linux-asoslari-va-terminal-navigatsiyasi)
3. [2-BOSQICH: Linux Oqimlari (Streams), Redirection va Quvurlar (Pipes)](#2-bosqich-linux-oqimlari-streams-redirection-va-quvurlar-pipes)
4. [3-BOSQICH: Matn va Ma'lumotlarni Filtrlash (Text Processing)](#3-bosqich-matn-va-malumotlarni-filtrlash-text-processing)
5. [4-BOSQICH: Foydalanuvchilar, Guruhlar va Ruxsatlar (Security & Permissions)](#4-bosqich-foydalanuvchilar-guruhlar-va-ruxsatlar-security--permissions)
6. [5-BOSQICH: Jarayonlar (Processes) va Tizim Monitoringi](#5-bosqich-jarayonlar-processes-va-tizim-monitoringi)
7. [6-BOSQICH: Disk, Fayl Tizimi va Saqlash (Storage & Filesystems)](#6-bosqich-disk-fayl-tizimi-va-saqlash-storage--filesystems)
8. [7-BOSQICH: Paketlar Boshqaruvi va Arxivlash](#7-bosqich-paketlar-boshqaruvi-va-arxivlash)
9. [8-BOSQICH: Systemd, Xizmatlar (Daemons) va Init](#8-bosqich-systemd-xizmatlar-daemons-va-init)
10. [9-BOSQICH: Tarmoq Asoslari (Networking for DevOps)](#9-bosqich-tarmoq-asoslari-networking-for-devops)
11. [10-BOSQICH: Tarmoq Diagnostikasi va Xavfsizlik Devorlari (Firewalls)](#10-bosqich-tarmoq-diagnostikasi-va-xavfsizlik-devorlari-firewalls)
12. [11-BOSQICH: SSH va Masofaviy Boshqaruv](#11-bosqich-ssh-va-masofaviy-boshqaruv)
13. [12-BOSQICH: Git va Versiyalarni Boshqarish (VCS)](#12-bosqich-git-va-versiyalarni-boshqarish-vcs)
14. [13-BOSQICH: Bash Scripting va Avtomatlashtirish](#13-bosqich-bash-scripting-va-avtomatlashtirish)
15. [14-BOSQICH: Python (DevOps uchun Amaliyot)](#14-bosqich-python-devops-uchun-amaliyot)
16. [15-BOSQICH: Docker va Konteynerizatsiya](#15-bosqich-docker-va-konteynerizatsiya)
17. [16-BOSQICH: Veb-Serverlar va Reverse Proxy (Nginx & Caddy)](#16-bosqich-veb-serverlar-va-reverse-proxy-nginx--caddy)
18. [17-BOSQICH: CI/CD Pipeline (GitHub Actions)](#17-bosqich-cicd-pipeline-github-actions)
19. [18-BOSQICH: Cloud Infratuzilma (AWS)](#18-bosqich-cloud-infratuzilma-aws)
20. [19-BOSQICH: Infratuzilma Kod Sifatida (Terraform - IaC)](#19-bosqich-infratuzilma-kod-sifatida-terraform---iac)
21. [20-BOSQICH: Konfiguratsiya Boshqaruvi (Ansible)](#20-bosqich-konfiguratsiya-boshqaruvi-ansible)
22. [21-BOSQICH: Kubernetes (K8s) Asoslari](#21-bosqich-kubernetes-k8s-asoslari)
23. [22-BOSQICH: Monitoring, Logging va Incident Management](#22-bosqich-monitoring-logging-va-incident-management)

---

## 🎖️ DARAJA VA XP TIZIMI (Gamification Ranks)

DevOps amaliy mashg'ulotlari, nosozliklarni bartaraf etish (`devops sim`) va testlar (`devops quiz`) orqali to'planadigan tajriba ballari (XP) va unvonlar zinapoyasi:

| XP Chegarasi | Daraja (Rank) | Bosqich Fokusi & Imkoniyatlari |
|:---|:---|:---|
| **0 XP** | 🐧 **Tux Cadet** | Boshlang'ich qadamlar, Linux va tizim asoslari |
| **600 XP** | 🔧 **Shell Apprentice** | Terminal navigatsiyasi, ruxsatlar, bash va skriptlar |
| **1400 XP** | 📦 **Container Wrangler** | Docker, Dockerfile, konteynerlar va tarmoq |
| **2200 XP** | 🚀 **Pipeline Pilot** | CI/CD (GitHub Actions), avtomatlashtirish, deploy |
| **3200 XP** | ☸️ **Cluster Captain** | Kubernetes (Pod, Deployment, Service) va Cloud |
| **4200 XP** | 🏗️ **Infra Architect** | Terraform (IaC), AWS Cloud arxitekturasi |
| **5200 XP** | 📡 **Observability Oracle** | Monitoring, Logging, Prometheus, Grafana |
| **6000+ XP** | 🎖️ **Junior DevOps Engineer** | To'liq sertifikatlangan mustaqil muhandis darajasi |

> **⭐ XP Ballari qanday yig'iladi?**
> * 🧠 **Quiz / Drill savollari (`devops quiz`):** Har bir to'g'ri javob uchun `+2 XP`
> * 🚑 **Tizimdagi insidentlarni tuzatish (`devops sim`):** Har bir muvaffaqiyatli yechim uchun `+25 dan +50 XP`
> * 🛠️ **Laboratoriya topshiriqlari (`devops verify`):** Har bir tasdiqlangan amaliy topshiriq uchun `+10 dan +100 XP`
> * 📊 **Holatni tekshirish:** Terminalda `devops rank` buyrug'i orqali joriy XP, yutuqlar (badges) va progress ko'riladi.

---

## 0-BOSQICH: Kompyuter va Tizim Arxitekturasi (Zero Baseline)
- [x] Kompyuter apparat ta'minoti (Hardware): CPU, RAM, Disk (HDD vs SSD vs NVMe) o‘zaro qanday ma'lumot almashadi.
- [x] Xotira ierarxiyasi (Registers ➔ L1/L2/L3 Cache ➔ RAM ➔ Disk) va ularning tezlik farqi.
- [x] CPU arxitekturasi: Core, Thread, vCPU (Virtual CPU) tushunchalari.
- [x] x86_64 (Intel/AMD) va ARM64 (Apple Silicon, AWS Graviton) farqi.
- [x] BIOS va UEFI tushunchasi.
- [x] Kompyuterning yuklanish jarayoni (Bootstrapping): Power On ➔ BIOS/UEFI ➔ Bootloader (GRUB) ➔ Linux Kernel ➔ Systemd (PID 1).
- [x] Kernel Space (Yadro sohasi) va User Space (Foydalanuvchi dasturlari sohasi) nima?
- [x] Tizim chaqiruvlari (System Calls / Syscalls) nima va ilovalar kernel bilan qanday gaplashadi.

---

## 1-BOSQICH: Linux Asoslari va Terminal Navigatsiyasi
- [x] Linux Fayl Tizimi Ierarxiyasi (FHS — Filesystem Hierarchy Standard):
  - [x] `/` — Root (barcha narsaning ildizi)
  - [x] `/bin` va `/usr/bin` — Binar ijro etiluvchi dasturlar
  - [x] `/sbin` va `/usr/sbin` — Tizim ma'muri (root) buyruqlari
  - [x] `/etc` — Tizim va dasturlar konfiguratsiya fayllari
  - [x] `/var` — O‘zgaruvchan ma'lumotlar (`/var/log`, `/var/lib`)
  - [x] `/tmp` — Vaqtinchalik fayllar (rebootda o‘chib ketadi)
  - [x] `/home` — Oddiy foydalanuvchilarning shaxsiy kataloglari
  - [x] `/root` — Superuser (root) shaxsiy katalogi
  - [x] `/dev` — Qurilmalar fayllari (`/dev/sda`, `/dev/null`, `/dev/random`)
  - [x] `/proc` — Virtual fayl tizimi (jarayonlar va yadro holati)
  - [x] `/sys` — Qurilmalar va drayverlar haqida yadro ma'lumotlari
  - [x] `/opt` — Uchinchi tomon dasturlari o‘rnatiladigan joy
- [x] Terminal navigatsiyasi:
  - [x] `pwd` — Hozir qaysi katalogda ekanlikni ko‘rish
  - [x] `cd` — Kataloglararo harakatlanish (`cd ~`, `cd ..`, `cd -`, `cd /`)
  - [x] Nisbiy yo‘l (Relative path) va Mutlaq yo‘l (Absolute path) farqi
  - [x] `ls` — Katalog tarkibini ko‘rish
  - [x] `ls -l` — Kengaytirilgan formatda ko‘rish (ruxsatlar, hajm, sana)
  - [x] `ls -a` — Yashirin fayllarni (`.` bilan boshlanuvchi) ko‘rish
  - [x] `ls -lh` — Hajmni odam tushunadigan formatda (KB, MB, GB) ko‘rish
  - [x] `ls -lt` — Oxirgi o‘zgartirilgan vaqti bo‘yicha tartiblash
  - [x] `ls -lS` — Hajmi bo‘yicha tartiblash
  - [x] `ls -laR` — Rekursiv ko‘rish (barcha ichki papkalar bilan)
  - [x] `ls -i` — Faylning Inode raqamini ko‘rish
- [x] Fayl va papkalar bilan asosiy amallar:
  - [x] `touch filename` — Bo‘sh fayl yaratish yoki timestamp yangilash
  - [x] `mkdir foldername` — Papka yaratish
  - [x] `mkdir -p path/to/nested/folder` — Ichma-ich papkalar ierarxiyasini birdaniga yaratish
  - [x] `cp file1 file2` — Fayldan nusxa olish
  - [x] `cp -r dir1 dir2` — Papkani ichidagi barcha narsalari bilan rekursiv nusxalash
  - [x] `cp -p` — Ruxsatlar va yaratilgan vaqtini saqlagan holda nusxalash
  - [x] `mv old_name new_name` — Fayl/papka nomini o‘zgartirish yoki boshqa joyga ko‘chirish
  - [x] `rm filename` — Faylni o‘chirish
  - [x] `rm -r foldername` — Papkani rekursiv o‘chirish
  - [x] `rm -f` — So‘ramasdan majburiy o‘chirish
  - [x] `rm -rf /` nega xavfli va nima sababdan himoyalanganligi
  - [x] `file filename` — Faylning haqiqiy turini (MIME type / binar yoki matn) aniqlash
  - [x] `stat filename` — Faylning batafsil metama'lumotlarini ko‘rish
  - [x] `ln target linkname` — Hard Link (qattiq bog‘lama) yaratish
  - [x] `ln -s /path/to/target linkname` — Soft/Symbolic Link (simvolik bog‘lama / shortcut) yaratish
  - [x] `ln -sf` — Mavjud linkni so‘ramasdan majburiy almashtirish (force)
  - [x] `readlink linkname` yoki `readlink -f linkname` — Simvolik havola qaysi manzilga ko‘rsatayotganini aniqlash
- [x] Fayllar va Dasturlarni qidirish (Search & Discovery):
  - [x] `find /path -name "*.log"` — Nom bo‘yicha fayllarni qidirish
  - [x] `find /path -type f -size +100M` — Hajmi 100MB dan katta bo‘lgan og‘ir fayllarni topish
  - [x] `find /path -mtime +7` — 7 kundan oldin o‘zgartirilgan eski fayllarni topish
  - [x] `find /path -perm -4000` — SUID ruxsati o‘rnatilgan fayllarni xavfsizlik auditi uchun topish
  - [x] `find /path -name "*.tmp" -exec rm -f {} \;` — Topilgan fayllar ustida buyruq bajarish (`-exec` va `-delete`)
  - [x] `which command` — Ijro etiluvchi binar dasturning `$PATH` dagi joylashuvini topish
  - [x] `whereis command` — Dastur binari, man qo‘llanmasi va manba kodini topish
  - [x] `type command` — Buyruq turini aniqlash (alias, shell builtin, funksiya yoki tashqi binar)

---

## 2-BOSQICH: Linux Oqimlari (Streams), Redirection va Quvurlar (Pipes)
- [x] Standart kiritish/chiqarish (Standard I/O Streams):
  - [x] File Descriptor 0 (`stdin`) — Standart kirish (klaviatura)
  - [x] File Descriptor 1 (`stdout`) — Standart chiqish (terminal ekrani)
  - [x] File Descriptor 2 (`stderr`) — Standart xatoliklar chiqishi (terminal ekrani)
- [x] Yo‘naltirish (Redirection) operatorlari:
  - [x] `>` — Natijani faylga yozish (mavjud faylni to‘liq o‘chirib ustidan yozadi / overwrite)
  - [x] `>>` — Natijani faylning oxiriga qo‘shish (append)
  - [x] `<` — Fayl ichidagi ma'lumotni dasturga `stdin` sifatida berish
  - [x] `2>` — Faqat xatoliklarni (`stderr`) alohida faylga yo‘naltirish
  - [x] `2>>` — Xatoliklarni fayl oxiriga qo‘shish
  - [x] `2>&1` — `stderr`ni `stdout` oqimiga birlashtirish
  - [x] `&>` yoki `>&` — Ham `stdout`, ham `stderr`ni bitta faylga yozish
  - [x] `/dev/null` — Linuxning "qora tuynugi" (keraksiz loglarni yo‘qotish)
  - [x] `command > /dev/null 2>&1` ifodasining qatorma-qator mantiqiy tahlili
- [x] Quvurlar (Pipes):
  - [x] `|` (Pipe) operatori nima va u bitta dastur chiqishini ikkinchisining kirishiga qanday uzatadi
  - [x] `tee` buyrug‘i — Ma'lumotni ham ekranga chiqarish, ham faylga yozish
  - [x] `tee -a` — Fayl oxiriga qo‘shish
  - [x] `xargs` buyrug‘i — Standart kiruvchi oqimni boshqa dastur argumentlariga aylantirish
  - [x] Buyruq almashtirish (Command Substitution): `$(command)` va ```` `command` ````
  - [x] Jarayonlarni almashtirish (Process Substitution): `<(command)` va `>(command)`

---

## 3-BOSQICH: Matn va Ma'lumotlarni Filtrlash (Text Processing)
- [x] Matn ko‘rish vositalari:
  - [x] `cat` — Kichik fayllarni ekranga chiqarish
  - [x] `cat -n` — Qator raqamlari bilan chiqarish
  - [x] `tac` — Faylni teskari tartibda (pastdan yuqoriga) chiqarish
  - [x] `head -n 20` — Faylning birinchi 20 qatorini ko‘rish
  - [x] `tail -n 20` — Faylning oxirgi 20 qatorini ko‘rish
  - [x] `tail -f /var/log/syslog` — Loglarni real vaqtda jonli kuzatish
  - [x] `tail -F` — Fayl o‘chib qayta yaratilsa ham (logrotate) kuzatishni davom ettirish
  - [x] `less` — Katta fayllarni xotirani to‘ldirmasdan qadamma-qadam o‘qish
  - [x] `less` ichida qidiruv (`/so'z`, `n`, `N`, `G`, `q`)
- [x] Qidiruv va Filtrlash (`grep` oilasi):
  - [x] `grep "pattern" file` — Aniq so‘zni qidirish
  - [x] `grep -i` — Katta-kichik harfni ajratmasdan qidirish (case-insensitive)
  - [x] `grep -v` — Qidirilgan so‘z QATNASHMAGAN qatorlarni chiqarish (inversion)
  - [x] `grep -r` yoki `grep -R` — Papka ichidagi barcha fayllardan rekursiv qidirish
  - [x] `grep -n` — Qator raqamini ko‘rsatish
  - [x] `grep -c` — Mos kelgan qatorlar sonini sanash
  - [x] `grep -l` — Faqat fayl nomlarini chiqarish
  - [x] `grep -E` — Regular Expressions (RegEx) yordamida qidirish
  - [x] `grep -o` — Butun qatorni emas, faqat mos kelgan so‘zning o‘zini chiqarish
- [x] Qayta ishlash va tahrirlash:
  - [x] `wc -l` — Qatorlar sonini sanash
  - [x] `wc -w` — So‘zlar sonini sanash
  - [x] `sort` — Matn qatorlarini alifbo bo‘yicha tartiblash
  - [x] `sort -n` — Sonlar bo‘yicha to‘g‘ri tartiblash (1, 2, 10)
  - [x] `sort -r` — Teskari tartiblash
  - [x] `sort -k` — Aniq ustun bo‘yicha tartiblash
  - [x] `uniq` — Ketma-ket kelgan bir xil qatorlarni tozalash (faqat `sort`dan keyin ishlaydi)
  - [x] `uniq -c` — Har bir takrorlangan qator necha marta uchraganini hisoblash
  - [x] `uniq -d` — Faqat takrorlangan qatorlarni ko‘rsatish
  - [x] `cut -d',' -f1,3` — Delimiter (ajratuvchi) bo‘yicha ustunlarni ajratib olish
  - [x] `tr` — Belgilarni almashtirish yoki o‘chirish (`tr 'a-z' 'A-Z'`, `tr -d '\r'`)
- [x] Murakkab matn qurollari:
  - [x] `sed` asoslari: Matn ichidagi so‘zni almashtirish (`sed 's/old/new/g' file`)
  - [x] `sed -i` — O‘zgarishni to‘g‘ridan-to‘g‘ri faylning o‘ziga saqlash
  - [x] `sed` bilan qatorlarni o‘chirish (`sed '/pattern/d' file`)
  - [x] `awk` asoslari: Ustunlar bilan ishlash (`awk '{print $1, $3}' file`)
  - [x] `awk` da ajratuvchi (delimiter) o‘rnatish: `awk -F':' '{print $1}' /etc/passwd`
  - [x] `awk` shartli filtrlash: `awk '$3 > 100 {print $0}' file`
  - [x] `awk` maxsus o‘zgaruvchilari: `NR` (qator raqami), `NF` (ustunlar soni)

---

## 4-BOSQICH: Foydalanuvchilar, Guruhlar va Ruxsatlar (Security & Permissions)
- [x] Foydalanuvchilar (Users):
  - [x] Linuxda foydalanuvchilar turlari: `root` (UID 0), tizim foydalanuvchilari (UID 1-999), oddiy foydalanuvchilar (UID 1000+)
  - [x] `/etc/passwd` fayli strukturasi (7 ta maydonning har birining ma'nosi)
  - [x] `/etc/shadow` fayli va parollarni xeshlash (sha512, bcrypt)
  - [x] `id` — Joriy foydalanuvchining UID va GID raqamlarini ko‘rish
  - [x] `whoami` — Joriy foydalanuvchi nomini bilish
  - [x] `useradd -m -s /bin/bash username` — Yangi foydalanuvchi yaratish
  - [x] `passwd username` — Foydalanuvchi parolini o‘zgartirish
  - [x] `usermod -aG groupname username` — Foydalanuvchini qo‘shimcha guruhga qo‘shish
  - [x] `userdel -r username` — Foydalanuvchini barcha fayllari bilan o‘chirish
- [x] Guruhlar (Groups):
  - [x] Guruh nima uchun kerak (resurslarga umumiy kirish huquqi)
  - [x] `/etc/group` fayli strukturasi
  - [x] `groupadd groupname` va `groupdel groupname`
  - [x] Primary Group (Asosiy guruh) va Secondary Groups (Qo‘shimcha guruhlar) farqi
- [x] Fayl Ruxsatlari (Permissions):
  - [x] Ruxsatlar matritsasi: `User` (u), `Group` (g), `Others` (o)
  - [x] Ruxsat turlari:
    - [x] `r` (Read) = 4
    - [x] `w` (Write) = 2
    - [x] `x` (Execute) = 1
    - [x] `-` (None) = 0
  - [x] Ruxsatlarning fayl va papkalarda farq qilishi:
    - [x] Papkada `r` nima qiladi (fayllar ro‘yxatini ko‘rish)
    - [x] Papkada `w` nima qiladi (fayl yaratish/o‘chirish)
    - [x] Papkada `x` nima qiladi (papkaning ichiga `cd` qilib kirish)
  - [x] `chmod` — Ruxsatlarni o‘zgartirish:
    - [x] Sakkizlik sanoq tizimi (Octal): `chmod 755`, `chmod 644`, `chmod 600`, `chmod 700`
    - [x] Simvolik usul: `chmod u+x`, `chmod g-w`, `chmod o=r`
    - [x] `chmod -R` — Rekursiv ruxsat berish
    - [x] Nega `chmod 777` productionda halokatli xato ekanligi
  - [x] `chown` va `chgrp`:
    - [x] `chown user:group file` — Egasi va guruhini o‘zgartirish
    - [x] `chown -R user:group directory` — Rekursiv o‘zgartirish
- [x] Maxsus ruxsatlar (Special Permissions):
  - [x] `umask` nima (standart ruxsatlarni hisoblash: 777 - umask yoki 666 - umask)
  - [x] **SUID (Set User ID — 4000):** Oddiy foydalanuvchi dasturni fayl egasi (root) huquqi bilan yurgizishi (`/usr/bin/passwd` misolida)
  - [x] **SGID (Set Group ID — 2000):** Papkada yaratilgan barcha yangi fayllar papka guruhini meros qilib olishi
  - [x] **Sticky Bit (1000):** Faqat fayl egasigina o‘z faylini o‘chira olishi (`/tmp` papkasi misolida)
- [x] Privilegiya boshqaruvi:
  - [x] `sudo` mexanizmi va xavfsizligi
  - [x] `visudo` orqali `/etc/sudoers` faylini xatosiz tahrirlash
  - [x] `/etc/sudoers.d/` katalogi va parolsiz sudo huquqini sozlash (`NOPASSWD`)
  - [x] `su - username` (login shell) va `su username` (non-login shell) farqi
- [x] Kengaytirilgan Ruxsatlar (POSIX ACL — Access Control Lists):
  - [x] `getfacl filename` — Faylning kengaytirilgan ACL ruxsatlar ro‘yxatini ko‘rish
  - [x] `setfacl -m u:username:rwx filename` — Standart guruhdan tashqari alohida foydalanuvchiga huquq berish
  - [x] `setfacl -m g:groupname:rx filename` — Alohida guruhga maxsus huquq berish
  - [x] `setfacl -x u:username filename` — Belgilangan ACL qoidasini o‘chirish
  - [x] `setfacl -b filename` — Barcha qo‘shimcha ACL ruxsatlarini tozalash
  - [x] `setfacl -d -m u::rwx,g::rx,o::r directory` — Papkada yangi yaratiladigan fayllar uchun Default ACL merosini belgilash
- [x] Fayl Atributlari (File Attributes — Xavfsizlik va Immutability):
  - [x] `lsattr filename` — Maxsus fayl atributlarini ko‘rish
  - [x] `chattr +i filename` — Faylni o‘zgarmas (immutable) qilish (hatto `root` ham o‘chirolmaydi va o‘zgartirolmaydi)
  - [x] `chattr -i filename` — Immutable qulfini yechish
  - [x] `chattr +a filename` — Faqat oxiriga ma'lumot qo‘shiladigan (append-only) qilish (loglar soxtalashtirilishining oldini olish)

---

## 5-BOSQICH: Jarayonlar (Processes) va Tizim Monitoringi
- [x] Jarayon (Process) tushunchasi:
  - [x] Jarayon nima va uning hayot sikli (Fork, Exec, Wait, Exit)
  - [x] `PID` (Process ID) va `PPID` (Parent Process ID)
  - [x] Zombi jarayonlar (Zombie processes) va Yetim jarayonlar (Orphan processes) nima
  - [x] `/proc` katalogi ichida har bir jarayon ma'lumotlarini o‘rganish (`/proc/$PID/status`, `/proc/$PID/cmdline`)
- [x] Jarayonlarni ko‘rish va tahlil qilish:
  - [x] `ps aux` — Barcha foydalanuvchilarning barcha jarayonlarini ko‘rish
  - [x] `ps -ef` — Standart formatda ko‘rish
  - [x] `pstree` — Jarayonlar daraxtini vizual ko‘rish
  - [x] `pgrep process_name` — Nom bo‘yicha PID topish
  - [x] `pidof process_name`
  - [x] `top` buyrug‘i interfeysi va metrikalari
  - [x] `htop` — Qulay va rangli jarayonlar menejeri
- [x] Signallar (Signals) va jarayonlarni to‘xtatish:
  - [x] Linux signallari nima va ular jarayonga qanday yetkaziladi
  - [x] `SIGTERM` (Signal 15) — Madaniyatli to‘xtatish (Graceful shutdown)
  - [x] `SIGKILL` (Signal 9) — Majburiy va darhol o‘ldirish (resurslarni tozalashga ulgurmaydi)
  - [x] `SIGHUP` (Signal 1) — Konfiguratsiyani qayta yuklash (Reload)
  - [x] `SIGINT` (Signal 2) — Terminaldan uzish (`Ctrl + C`)
  - [x] `SIGSTOP` (Signal 19) — Jarayonni vaqtincha to‘xtatib turish (`Ctrl + Z`)
  - [x] `kill -15 PID` va `kill -9 PID`
  - [x] `pkill process_name` va `killall process_name`
- [x] Job Control (Terminalda vazifalarni boshqarish):
  - [x] `&` belgisi orqali buyruqni orqa fonda (background) yurgizish
  - [x] `jobs` — Fondagi vazifalar ro‘yxatini ko‘rish
  - [x] `fg %1` — Vazifani old fonga (foreground) qaytarish
  - [x] `bg %1` — To‘xtab turgan vazifani fonda davom ettirish
  - [x] `nohup command &` — Terminal yopilsa ham jarayon o‘lmasligini ta'minlash
  - [x] `disown` — Jarayonni terminal nazoratidan chiqarish
- [x] Tizim resurslari va yuki (Load Average):
  - [x] `uptime` — Tizim qancha vaqtdan beri ishlayotganini ko‘rish
  - [x] Load Average nima (1 daqiqa, 5 daqiqa, 15 daqiqalik o‘rtacha yuk)
  - [x] CPU Core soni va Load Average nisbati (tizim tiqilinchini aniqlash)
  - [x] `free -m` va `free -h` — Operativ xotira (RAM) va Swap holati
  - [x] Swap xotira nima va OOM Killer (Out Of Memory Killer) qanday ishlaydi
  - [x] `dmesg -T | grep -i oom` — OOM Killer xatolarini logdan topish
  - [x] `vmstat 1 5` — Virtual xotira va CPU statistikasini soniyama-soniya ko‘rish
  - [x] `iostat -xz 1` — Disk I/O tezligi va tiqilinchini tekshirish
- [x] Ochiq Fayllar va Soketlar tahlili (`lsof`):
  - [x] `lsof -i :port` — Portni qaysi dastur/jarayon band qilib turganini aniqlash
  - [x] `lsof -p PID` — Jarayon tomonidan ochiq ushlab turilgan fayllar va kutubxonalar ro‘yxati
  - [x] `lsof -u username` — Foydalanuvchining ochiq fayllari
- [x] Jarayonlar Prioriteti (CPU Scheduling):
  - [x] `nice -n 10 command` — Yangi jarayonni pastroq prioritet bilan yurgizish (-20 eng yuqori, 19 eng past)
  - [x] `renice -n -5 -p PID` — Ishlab turgan jarayonning prioritetini o‘zgartirish

---

## 6-BOSQICH: Disk, Fayl Tizimi va Saqlash (Storage & Filesystems)
- [x] Blokli qurilmalar (Block Devices):
  - [x] `/dev/sdX` (SATA/SCSI disklari) va `/dev/nvmeXnY` (NVMe disklari) nomlanishi
  - [x] MBR (Master Boot Record) va GPT (GUID Partition Table) farqlari
  - [x] `lsblk` — Blokli qurilmalar daraxtini ko‘rish
  - [x] `fdisk -l` — Disk bo‘limlari (partitions) ro‘yxatini ko‘rish
  - [x] `blkid` — Disk bo‘limlarining UUID (Unique ID) raqamlarini ko‘rish
- [x] Fayl tizimlari (Filesystems):
  - [x] Fayl tizimi nima (ext4, xfs, btrfs, zfs)
  - [x] `mkfs.ext4 /dev/sdb1` — Bo‘limni formatlash
  - [x] Inode nima (fayl nomi, ruxsati, hajmi va ma'lumot bloklariga ko‘rsatkich)
  - [x] Diskda joy bo‘la turib, nima sababdan fayl yaratib bo‘lmasligi (`df -i` inode tugashi)
- [x] Diskdan foydalanishni tahlil qilish:
  - [x] `df -h` — Disk bo‘limlarining bandligini odam tushunadigan formatda ko‘rish
  - [x] `df -i` — Inode'lar bandligini tekshirish
  - [x] `du -sh folder/` — Papkaning umumiy diskdagi hajmini hisoblash
  - [x] `du -ah --max-depth=1 /var | sort -hr | head -n 10` — Diskni to‘ldirgan eng katta 10 ta papkani topish
  - [x] `ncdu` — Diskni vizual tozalash vositasi
- [x] Montirovka qilish (Mounting):
  - [x] `mount /dev/sdb1 /mnt` — Diskni katalogga ulash
  - [x] `umount /mnt` — Diskni uzish
  - [x] `lsof +D /mnt` yoki `fuser -m /mnt` — "Target is busy" xatosida diskni qaysi jarayon ushlab turganini topish
  - [x] `/etc/fstab` fayli strukturasi (6 ta maydon: Device, Mountpoint, Type, Options, Dump, Pass)
  - [x] Diskni UUID orqali `/etc/fstab` ga avtomat ulanadigan qilib kiritish
  - [x] `mount -a` — `/etc/fstab` ni xatosiz qayta tekshirib ulash
- [x] Bog‘lamalar (Links):
  - [x] Hard Link (Qattiq bog‘lama) nima: bitta inodega bir nechta ism berish (`ln file link`)
  - [x] Soft/Symbolic Link (Simvolik bog‘lama / Shortcut) nima (`ln -s /path/to/target linkname`)
  - [x] Hard link va Soft link farqlari (turli disklarda ishlashi, original o‘chganda nima bo‘lishi)
  - [x] "Broken symlink" (singan simvolik havola) nima va uni qanday aniqlash
- [x] Swap (Virtual Xotira) yaratish va boshqarish (Cloud / EC2 uchun zarur):
  - [x] `fallocate -l 2G /swapfile` — 2GB swap fayl ajratish
  - [x] `chmod 600 /swapfile` — Swap xavfsizligini ta'minlash (faqat root)
  - [x] `mkswap /swapfile` — Faylni swap formatiga keltirish
  - [x] `swapon /swapfile` va `swapoff /swapfile` — Swapni yoqish va o‘chirish
  - [x] Swapni `/etc/fstab` ga doimiy kiritish
  - [x] `sysctl vm.swappiness=10` — RAM tugamasdan turib swapga murojaat qilishni cheklash

---

## 7-BOSQICH: Paketlar Boshqaruvi va Arxivlash
- [x] Linux Paket Menejerlari:
  - [x] Debian/Ubuntu oilasi: `apt`, `dpkg`
  - [x] RHEL/CentOS/Fedora oilasi: `dnf`, `yum`, `rpm`
  - [x] Arch Linux oilasi: `pacman`
  - [x] Paket keshini yangilash (`apt update` vs `apt upgrade`)
  - [x] Paketlarni o‘rnatish, o‘chirish va tozalash (`apt install`, `apt remove`, `apt purge`, `apt autoremove`)
  - [x] Repozitoriylar nima va ular qayerda saqlanadi (`/etc/apt/sources.list`, `/etc/apt/sources.list.d/`)
- [x] Arxivlash va Siqish (Archiving & Compression):
  - [x] Arxivlash (`tar`) va Siqish (`gzip`, `bzip2`, `xz`) o‘rtasidagi farq
  - [x] `tar -cvf archive.tar folder/` — Arxiv yaratish (Create, Verbose, File)
  - [x] `tar -xvf archive.tar` — Arxivni ochish (Extract)
  - [x] `tar -czvf archive.tar.gz folder/` — Gzip bilan siqilgan arxiv yaratish
  - [x] `tar -xzvf archive.tar.gz` — Gzip arxivini ochish
  - [x] `tar -tf archive.tar` — Arxivni ochmasdan ichidagi fayllarni ko‘rish
  - [x] `gzip file` va `gunzip file.gz`
  - [x] `zip -r archive.zip folder/` va `unzip archive.zip`

---

## 8-BOSQICH: Systemd, Xizmatlar (Daemons) va Init
- [ ] Init tizimlari evolyutsiyasi: SysVinit ➔ Upstart ➔ Systemd.
- [x] Systemd nima va nega u PID 1 sifatida ishlaydi.
- [ ] Systemd Unit turlari: `.service`, `.socket`, `.target`, `.timer`, `.mount`.
- [ ] Systemd Target tushunchasi (Runlevels o‘rniga): `multi-user.target`, `graphical.target`, `rescue.target`.
- [ ] `systemctl` boshqaruv buyruqlari:
  - [x] `systemctl start service_name` — Ishga tushirish
  - [x] `systemctl stop service_name` — To‘xtatish
  - [x] `systemctl restart service_name` — Qayta ishga tushirish
  - [x] `systemctl reload service_name` — Konfiguratsiyani uzilishsiz yangilash
  - [x] `systemctl status service_name` — Holatini ko‘rish
  - [x] `systemctl enable service_name` — Server yonganda avtomat ishga tushadigan qilish
  - [x] `systemctl disable service_name` — Avtomat ishga tushishni o‘chirish
  - [x] `systemctl is-active service_name` va `systemctl is-enabled service_name`
  - [ ] `systemctl daemon-reload` — Yangi yoki o‘zgargan unit fayllarni tizimga tanitish
  - [ ] `systemctl mask service_name` — Xizmatni hech kim va hech qachon yoqa olmasligi uchun qulflash
- [ ] Unit Fayl Strukturasi (`.service`):
  - [ ] `[Unit]` bo‘limi:
    - [x] `Description=` — Inson tushunadigan izoh
    - [ ] `After=` va `Before=` — Qaysi xizmatlardan oldin/keyin yoqilishi
    - [ ] `Wants=` (tavsiya) va `Requires=` (qat'iy bog‘liqlik) farqi
  - [ ] `[Service]` bo‘limi:
    - [x] `ExecStart=` — Ishga tushirish buyrug‘i (DOIM to‘liq yo‘l bilan)
    - [ ] `ExecStop=` va `ExecReload=`
    - [x] `WorkingDirectory=` — Dastur qaysi papka ichida turib ishlashi
    - [x] `User=` va `Group=` — Xavfsizlik uchun xizmatni cheklangan user nomidan yurgizish
    - [x] `Restart=` parametrlari (`always`, `on-failure`, `no`)
    - [x] `RestartSec=` — Qayta tirilish orasidagi tanaffus (CrashLoop bo‘ronidan saqlash)
    - [ ] `Environment=` va `EnvironmentFile=` — Muhit o‘zgaruvchilarini yuklash
    - [ ] `Type=` turlari (`simple`, `exec`, `forking`, `oneshot`, `notify`)
  - [ ] `[Install]` bo‘limi:
    - [ ] `WantedBy=multi-user.target` — Qaysi targetga ulanishi
- [ ] Jurnallar va Loglar (`journalctl`):
  - [ ] `journalctl -u service_name` — Faqat ma'lum bir xizmat loglarini ko‘rish
  - [ ] `journalctl -u service_name -f` — Loglarni real vaqtda jonli kuzatish
  - [ ] `journalctl -u service_name -n 50` — Oxirgi 50 qatorni ko‘rish
  - [ ] `journalctl -b` — Faqat oxirgi kompyuter yoqilgandan keyingi loglarni ko‘rish
  - [ ] `journalctl -p err` — Faqat xatolik (Error/Critical) darajasidagi loglarni filtrlash
  - [ ] `journalctl --since "1 hour ago"` — Vaqt bo‘yicha qidirish
  - [ ] `journalctl --vacuum-size=500M` — Loglar hajmini tozalash va cheklash
- [ ] Systemd User Services:
  - [ ] `~/.config/systemd/user/` katalogi maqsadi (sudo'siz shaxsiy xizmatlar)
  - [ ] `systemctl --user` buyruqlari
  - [ ] `loginctl enable-linger username` (user tizimdan chiqib ketsa ham xizmat fon rejimida ishlashini ta'minlash)
- [ ] Rejali vazifalar (Cron vs Timers):
  - [ ] `cron` sintaksisi: `* * * * *` (Minut, Soat, Kun, Oy, Hafta kuni)
  - [x] `crontab -e` (tahrirlash) va `crontab -l` (ko‘rish)
  - [ ] Systemd Timer (`.timer`) yaratish va afzalliklari

---

## 9-BOSQICH: Tarmoq Asoslari (Networking for DevOps)
- [x] Tarmoq modellari:
  - [x] OSI 7 qatlamli modeli (Physical, Data Link, Network, Transport, Session, Presentation, Application)
  - [x] TCP/IP 4 qatlamli modeli (Link, Internet, Transport, Application)
  - [x] Har bir qatlamda ma'lumot qanday enkapsulyatsiya bo‘lishi (Frame ➔ Packet ➔ Segment ➔ Data)
- [x] IP Manzillash (IPv4):
  - [x] IP manzil strukturasi (32 bit, 4 ta oktet)
  - [x] Subnet Mask (Tarmoq niqobi) nima (`255.255.255.0`)
  - [x] **CIDR (Classless Inter-Domain Routing) notatsiyasi:**
    - [x] `/32` — Yagona 1 ta IP manzil
    - [x] `/24` — 256 ta IP (254 ta foydalanish mumkin)
    - [x] `/16` — 65 536 ta IP
    - [x] Tarmoq manzili (Network ID) va Efir manzili (Broadcast IP) tushunchalari
  - [x] Ommaviy (Public) va Maxfiy (Private) IP manzillar:
    - [x] RFC 1918 standartidagi lokal tarmoq diapazonlari:
      - [x] `10.0.0.0/8`
      - [x] `172.16.0.0/12`
      - [x] `192.168.0.0/16`
    - [x] Loopback diapazoni: `127.0.0.0/8` (`127.0.0.1` localhost)
    - [x] Nega `0.0.0.0` barcha interfeyslarni bildiradi (INADDR_ANY)
- [x] Transport protokollari:
  - [x] **TCP (Transmission Control Protocol):**
    - [x] Kafolatlangan yetkazish, ulanishga asoslangan
    - [x] TCP 3-Way Handshake (SYN ➔ SYN-ACK ➔ ACK)
    - [x] Ulanishni yopish (FIN ➔ ACK)
    - [x] Paketlar ketma-ketligi va yo‘qolgan paketlarni qayta so‘rash
  - [x] **UDP (User Datagram Protocol):**
    - [x] Ulanishsiz, kafolatsiz, lekin o‘ta tez (DNS, video oqimlar)
- [x] Portlar tushunchasi:
  - [x] Port nima (bitta IP ichida qaysi dasturga murojaat qilinayotganini belgilovchi raqam: 1–65535)
  - [x] Mashhur standart portlar:
    - [x] `22` — SSH
    - [x] `53` — DNS
    - [x] `80` — HTTP
    - [x] `443` — HTTPS
    - [x] `3306` — MySQL
    - [x] `5432` — PostgreSQL
    - [x] `6379` — Redis
    - [x] `27017` — MongoDB
- [x] Asosiy tarmoq xizmatlari:
  - [x] **DNS (Domain Name System):**
    - [x] Domenni IP ga aylantirish ierarxiyasi (Root serverlar ➔ TLD ➔ Authoritative DNS)
    - [x] DNS Yozuv turlari: `A`, `AAAA`, `CNAME`, `MX`, `TXT`, `PTR`, `NS`, `SOA`
    - [x] DNS TTL (Time To Live) va kesh tushunchasi
    - [x] `/etc/hosts` fayli (lokal DNSOverride)
    - [x] `/etc/resolv.conf` fayli (Nameserverlarni ko‘rsatish)
  - [x] **NAT (Network Address Translation):**
    - [x] SNAT (Source NAT) va DNAT (Destination NAT) / Port Forwarding
    - [x] Qanday qilib butun ofis bitta Public IP orqali internetga chiqadi
  - [x] **DHCP (Dynamic Host Configuration Protocol):**
    - [x] DORA jarayoni (Discover, Offer, Request, Acknowledge)

---

## 10-BOSQICH: Tarmoq Diagnostikasi va Xavfsizlik Devorlari (Firewalls)
- [ ] Tarmoq interfeyslari va marshrutlash (Routing):
  - [x] `ip addr` yoki `ip a` — Barcha tarmoq kartalari va ularning IP manzillarini ko‘rish
  - [ ] `ip link set eth0 up/down` — Tarmoq kartasini yoqish/o‘chirish
  - [ ] `ip route` — Standart shlyuz (Default Gateway) va marshrutlar jadvalini ko‘rish
- [ ] Tarmoq tekshirish va nosozliklarni qidirish (Troubleshooting):
  - [x] `ping host` — ICMP orqali server bilan aloqani va paket yo‘qolishini (packet loss) tekshirish
  - [x] `ping -c 4 host` — Aniq 4 ta paket yuborish
  - [ ] `traceroute host` yoki `mtr host` — Paket internet bo‘ylab qaysi marshrutizatorlar (hop) orqali o‘tayotganini va qayerda tiqilayotganini aniqlash
  - [x] `dig domain.com` — DNS serverdan to‘liq yozuvlarni so‘rash
  - [x] `dig domain.com +short` — Faqat IP natijani olish
  - [x] `dig @8.8.8.8 domain.com` — Aniq DNS serverga murojaat qilish
  - [x] `nslookup domain.com` va `host domain.com`
- [ ] Ochiq portlar va ulanishlarni tekshirish:
  - [x] `ss -tulpn` — Serverda qaysi portlar qaysi dasturlar tomonidan eshitilayotganini (`LISTEN`) ko‘rish:
    - [x] `-t` (TCP), `-u` (UDP), `-l` (Listening), `-p` (Process/PID), `-n` (Numeric portlar)
  - [x] `netstat -tulpn` (eski muqobili)
  - [ ] `nc -zv host port` (Netcat) — Tashqi serverdagi port ochiq yoki yopiqligini 1 soniyada tekshirish
  - [x] `nmap -p 80,443,22 host` — Server portlarini skanerlash
- [ ] HTTP so‘rovlari vositasi (`curl`):
  - [x] `curl http://example.com` — HTML/JSON javobni olish
  - [ ] `curl -I http://example.com` — Faqat HTTP Header'larni ko‘rish (Status code: 200, 301, 404, 502)
  - [ ] `curl -v http://example.com` — To‘liq batafsil ulanish jarayonini (Handshake, SSL, Headers) ko‘rish
  - [ ] `curl -X POST -H "Content-Type: application/json" -d '{"key":"value"}' URL` — REST API ga POST so‘rov yuborish
  - [ ] `curl -k` yoki `--insecure` — Noto‘g‘ri/o‘zi imzolagan SSL sertifikatlarni chetlab o‘tish
  - [ ] `curl -L` — Redirect'lar (301/302) orqasidan ergashish
  - [ ] `curl -s` (Silent mode) skriptlar uchun
  - [ ] `wget URL` — Fayllarni internetdan to‘g‘ridan-to‘g‘ri yuklab olish
- [ ] Paketlarni ushlash va tahlil qilish:
  - [ ] `tcpdump -i any port 80 -nn -X` — Tarmoqdan o‘tayotgan tirik xom paketlarni tahlil qilish
- [ ] Linux Xavfsizlik Devorlari (Firewalls):
  - [ ] `iptables` asosiy tushunchalari: Tables (Filter, Nat) va Chains (INPUT, OUTPUT, FORWARD)
  - [x] Qoidalar: `ACCEPT`, `DROP`, `REJECT`
  - [ ] `iptables -L -v -n` — Faol qoidalarni ko‘rish
  - [x] `ufw` (Uncomplicated Firewall — Ubuntu):
    - [x] `ufw status`
    - [x] `ufw allow 22/tcp`
    - [ ] `ufw allow from 192.168.1.50 to any port 3306`
    - [x] `ufw enable` va `ufw disable`
  - [ ] `firewalld` (RHEL/CentOS): zonalarga asoslangan boshqaruv (`firewall-cmd`)

---

## 11-BOSQICH: SSH va Masofaviy Boshqaruv
- [x] SSH (Secure Shell) protokoli nima (22-port, shifrlangan kanal).
- [x] Parolli autentifikatsiya nega xavfli (Brute-force hujumlari).
- [x] Asimmetrik kriptografiya (Public va Private Key juftligi) qanday ishlaydi:
  - [x] Private Key — faqat sizning kompyuteringizda saqlanadi (hech kimga berilmaydi!)
  - [x] Public Key — serverga joylanadi
- [ ] SSH kalitlarini yaratish:
  - [ ] `ssh-keygen -t ed25519 -C "email@example.com"` (Zamonaviy, xavfsiz va tez)
  - [ ] `ssh-keygen -t rsa -b 4096` (Eski RSA standarti)
  - [ ] Kalitga pass-phrase (parol) qo‘yish va `ssh-agent` orqali uni keshda saqlash
- [ ] Serverga kalitni o‘rnatish:
  - [ ] `ssh-copy-id -i ~/.ssh/id_ed25519.pub user@server_ip`
  - [ ] Qo‘lda o‘rnatish: `~/.ssh/authorized_keys` fayliga public keyni qo‘shish
  - [ ] **Kritik ruxsatlar qoidasi (aks holda SSH kiritmaydi):**
    - [x] `chmod 700 ~/.ssh`
    - [ ] `chmod 600 ~/.ssh/authorized_keys`
    - [ ] `chmod 600 ~/.ssh/id_ed25519`
- [ ] Server xavfsizligini ta'minlash (`/etc/ssh/sshd_config`):
  - [x] `PasswordAuthentication no` — Parol bilan kirishni butunlay taqiqlash
  - [x] `PermitRootLogin no` — To‘g‘ridan-to‘g‘ri root bo‘lib kirishni taqiqlash
  - [x] `Port 2222` — Standart portni o‘zgartirish
  - [x] `sudo systemctl restart sshd`
- [x] SSH mijoz konfiguratsiyasi (`~/.ssh/config`):
  - [x] Har safar uzun IP va kalit yo‘lini yozmaslik uchun aliaslar yaratish:
    ```ini
    Host myserver
        HostName 198.51.100.5
        User ubuntu
        Port 22
        IdentityFile ~/.ssh/my_key
    ```
  - [x] `ssh myserver` orqali 1 soniyada ulanish
  - [ ] SSH Multiplexing (`ControlMaster`, `ControlPath`, `ControlPersist`) ulanishni 0.1s ga tezlashtirish
- [ ] SSH orqali portlarni yo‘naltirish (SSH Tunneling):
  - [ ] **Local Port Forwarding (`ssh -L 8080:localhost:5432 user@server`):** Serverdagi yopiq bazani lokal kompyuterda ochish
  - [ ] **Remote Port Forwarding (`ssh -R`):** Lokal dasturni tashqi serverga ko‘rsatish
- [ ] Fayllarni xavfsiz ko‘chirish:
  - [x] `scp file user@server:/remote/dir/`
  - [x] `scp -r folder/ user@server:/remote/dir/`
  - [ ] `rsync -avz --progress local/ user@server:/remote/` — Faqat o‘zgargan fayllarni siqib, delta orqali nusxalash
  - [ ] `rsync --delete` — Manbada o‘chirilgan fayllarni serverda ham o‘chirib to‘liq sinxronlash

---

## 12-BOSQICH: Git va Versiyalarni Boshqarish (VCS)
- [x] Git Mental Modeli:
  - [ ] Uchta hudud: Working Directory ➔ Staging Area (Index) ➔ Git Repository (Commits)
  - [ ] Fayl holatlari: Untracked ➔ Modified ➔ Staged ➔ Committed
- [x] Boshlang‘ich sozlamalar:
  - [x] `git config --global user.name "Ismingiz"`
  - [x] `git config --global user.email "emailingiz"`
  - [ ] `git config --global init.defaultBranch main`
  - [x] GitHub bilan SSH orqali bog‘lanish
- [x] Asosiy buyruqlar:
  - [x] `git init` — Yangi repozitoriy ochish
  - [x] `git clone <url>` — Mavjud repozitoriyni yuklab olish
  - [x] `git status` — Hozirgi holatni ko‘rish
  - [x] `git add file` va `git add .` — Staging areaga o‘tkazish
  - [x] `git diff` — Working directorydagi o‘zgarishlarni ko‘rish
  - [ ] `git diff --staged` — Staging areadagi o‘zgarishlarni ko‘rish
  - [x] `git commit -m "commit xabari"` — O‘zgarishlarni qayd etish
  - [ ] `git log --oneline --graph --decorate` — Tarixni chiroyli daraxt shaklida ko‘rish
  - [ ] `git show <commit_hash>` — Aniq bitta commitda nima o‘zgarganini ko‘rish
- [ ] Tarmoqlar (Branches):
  - [x] Branch nima (commits zanjiriga ko‘rsatuvchi yengil marker)
  - [x] `git branch` — Tarmoqlar ro‘yxati
  - [x] `git branch feature-name` — Yangi tarmoq ochish
  - [x] `git checkout feature-name` yoki `git switch feature-name` — Tarmoqqa o‘tish
  - [x] `git checkout -b feature-name` — Ochish va birdaniga o‘tish
  - [ ] `git merge feature-name` — Tarmoqni asosiy tarmoqqa birlashtirish
  - [ ] Merge Conflict (Ziddiyat) nima va uni qanday hal qilish (`<<<<<<< HEAD`, `=======`, `>>>>>>>`)
  - [ ] `git rebase main` — Tarixni chiziqli (toza) saqlash usuli
  - [ ] Fast-forward merge va 3-way merge farqi
- [ ] Masofaviy repozitoriy (Remote):
  - [x] `git remote -v` — Masofaviy manzillarni ko‘rish
  - [ ] `git fetch` — Serverdagi yangiliklarni yuklab olish (lekin merge qilmaslik)
  - [ ] `git pull` — `fetch` + `merge`ni birdaniga bajarish
  - [x] `git push origin branch-name` — O‘zgarishlarni serverga yuklash
- [ ] Xatolarni bekor qilish (Undoing changes):
  - [ ] `git restore file` — O‘zgartirilgan faylni oxirgi commit holatiga qaytarish
  - [ ] `git restore --staged file` — Faylni staging areadan chiqarish
  - [ ] `git commit --amend` — Oxirgi commit xabarini yoki tarkibini to‘g‘rilash
  - [x] `git stash` — Tugallanmagan ishlarni vaqtincha cho‘ntakka olib turish
  - [ ] `git stash pop` — Saqlangan ishlarni qaytarib olish
  - [ ] `git reset --soft HEAD~1` — Oxirgi commitni bekor qilish, lekin kodni saqlab qolish
  - [ ] `git reset --hard HEAD~1` — Oxirgi commitni kodi bilan birga butunlay yo‘q qilish (xavfli!)
  - [ ] `git revert <commit_hash>` — Xatolik kiritgan commitni bekor qiluvchi yangi xavfsiz commit yaratish
- [x] Tozalik:
  - [x] `.gitignore` fayli sintaksisi (`*.log`, `node_modules/`, `.env`)
  - [x] Maxfiy kalitlar va parollarni hech qachon gitga qo‘shmaslik qoidasi

---

## 13-BOSQICH: Bash Scripting va Avtomatlashtirish
- [x] Skript anatomiyasi:
  - [x] Shebang: `#!/usr/bin/env bash` (nega aynan shu uslub to‘g‘ri ekanligi)
  - [x] Skriptga ijro ruxsatini berish: `chmod +x script.sh`
  - [x] Skriptni yurgizish: `./script.sh` yoki `bash script.sh`
- [ ] **Xavfsiz Skripting Qoidasi (Unofficial Strict Mode):**
  - [ ] `set -e` — Biror buyruq xato bilan tugasa, darhol to‘xtash
  - [ ] `set -u` — E'lon qilinmagan o‘zgaruvchi ishlatilsa, xato berish
  - [ ] `set -o pipefail` — Quvur ichidagi bitta buyruq yiqilsa ham xato deb hisoblash
  - [ ] `set -euo pipefail` — Har bir professional skriptning birinchi qatori
- [ ] O‘zgaruvchilar va Ma'lumot turlari:
  - [x] O‘zgaruvchi e'lon qilish: `NAME="Sanjar"` (bo‘sh joy qoldirish qat'iyan man etiladi)
  - [x] Qo‘shtirnoqlar farqi:
    - [x] Qattiq qo‘shtirnoq (`'...'`) — o‘zgaruvchini kengaytirmaydi (literal)
    - [x] Yumshoq qo‘shtirnoq (`"..."`) — o‘zgaruvchilarni qiymatiga almashtiradi (`$NAME`)
  - [ ] Maxsus o‘zgaruvchilar:
    - [ ] `$?` — Oxirgi bajarilgan buyruqning chiqish kodi (Exit Code: 0 = muvaffaqiyat, 0 dan farqli = xato)
    - [ ] `$#` — Skriptga berilgan argumentlar soni
    - [ ] `$0` — Skriptning o‘zining nomi
    - [x] `$1, $2, $3` — 1-chi, 2-chi, 3-chi argumentlar
    - [ ] `$@` va `$*` — Barcha argumentlar ro‘yxati
    - [x] `$$` — Skriptning o‘zining PID raqami
- [ ] Shart operatorlari (Conditionals):
  - [x] `if [ condition ]; then ... fi` va zamonaviy `if [[ condition ]]; then ... fi`
  - [x] Sonlarni solishtirish: `-eq`, `-ne`, `-lt`, `-le`, `-gt`, `-ge`
  - [ ] Satrlarni solishtirish: `==`, `!=`, `-z` (satr bo‘shligini tekshirish), `-n` (satr to‘laligini tekshirish)
  - [ ] Fayl va papkalarni tekshirish:
    - [ ] `-f /path/to/file` — Fayl mavjudmi?
    - [ ] `-d /path/to/dir` — Papka mavjudmi?
    - [ ] `-s /path/to/file` — Fayl bo‘sh emasmi?
    - [ ] `-x /path/to/file` — Fayl ijro etiluvchimi?
  - [x] Mantiqiy bog‘lovchilar: `&&` (AND), `||` (OR), `!` (NOT)
  - [x] `command1 && command2` (1-chi muvaffaqiyatli bo‘lsa, 2-chini bajar)
  - [x] `command1 || command2` (1-chi xato bo‘lsa, 2-chini bajar)
- [ ] Sikllar (Loops):
  - [x] `for item in apple banana orange; do ... done`
  - [ ] `for file in /var/log/*.log; do ... done`
  - [ ] `for ((i=1; i<=10; i++)); do ... done`
  - [ ] `while [ condition ]; do ... done`
  - [ ] Faylni qatorma-qator to‘g‘ri o‘qish:
    ```bash
    while IFS= read -r line; do
        echo "Qator: $line"
    done < file.txt
    ```
- [ ] Funksiyalar (Functions):
  - [ ] Funksiya e'lon qilish: `log_message() { local msg="$1"; ... }`
  - [ ] `local` kalit so‘zi bilan o‘zgaruvchilar doirasini cheklash
  - [ ] Funksiyadan qiymat qaytarish (`return 0` yoki `echo "natija"`)
- [ ] Trap va xatolarni ushlash:
  - [ ] `trap 'rm -f /tmp/tempfile; echo "Tozalandi"' EXIT` — Skript qanday to‘xtashidan qat'i nazar vaqtinchalik fayllarni o‘chirish
- [ ] Real DevOps amaliy vazifasi:
  - [ ] Server monitoring skripti: Disk > 85% yoki RAM > 90% bo‘lsa, log yozadigan va Telegramga xabar yuboradigan skript yozish

---

## 14-BOSQICH: Python (DevOps uchun Amaliyot)
- [x] Nega DevOps'ga Python kerak (Bash yetmay qolgan joyda murakkab JSON, API va avtomatlashtirish uchun).
- [ ] Python asoslari:
  - [x] O‘zgaruvchilar, List, Dictionary, Tuples
  - [ ] Shartlar va Sikllar (`if`, `for`, `while`)
  - [ ] Funksiyalar va Xatolarni ushlash (`try ... except ... finally`)
- [ ] DevOps uchun muhim kutubxonalar:
  - [ ] `sys` va `sys.argv`, `sys.exit(1)`
  - [ ] `os` va `os.environ.get("PORT", 8080)`, `os.path`
  - [ ] `pathlib` — Zamonaviy fayllar bilan ishlash
  - [ ] `json` — JSON fayllarni o‘qish va yozish (`json.loads`, `json.dumps`)
  - [ ] `subprocess` moduli: Linux buyruqlarini Python ichidan yurgizish (`subprocess.run(["docker", "ps"], capture_output=True, text=True)`)
- [ ] Tarmoq va API so‘rovlari (`requests` yoki `urllib`):
  - [ ] Tashqi API lardan ma'lumot olish (GET)
  - [ ] Alert yuborish (Telegram botga xabar yuborish skripti)
- [ ] Virtual muhit (Virtualenv):
  - [ ] `python -m venv .venv`
  - [ ] `source .venv/bin/activate`
  - [x] `pip install -r requirements.txt` va `pip freeze > requirements.txt`

---

## 15-BOSQICH: Docker va Konteynerizatsiya
- [x] Konteyner Mental Modeli:
  - [x] Virtual Mashina (VM) va Konteyner farqlari (Hypervisor vs OS-level virtualization)
  - [x] Linux Yadro mexanizmlari:
    - [x] **Namespaces (Izolyatsiya):** PID (jarayonlar), NET (tarmoq), MNT (fayl tizimi), IPC, UTS, USER
    - [x] **Control Groups (Cgroups):** Resurslarni cheklash (CPU, RAM, Disk I/O limitlari)
    - [x] **UnionFS / Overlay2:** Qatlamli (Layered) fayl tizimi
- [ ] Docker Arxitekturasi:
  - [x] Docker Client (CLI) ➔ Docker Daemon (`dockerd`) ➔ `containerd` ➔ `runc`
  - [x] Docker Image (Rasm/Qolip) va Docker Container (Tirik nusxa) farqi
- [ ] Konteynerlar bilan ishlash buyruqlari:
  - [x] `docker run -d --name mynginx -p 8080:80 nginx:alpine` buyrug‘ining har bir parametrini tushunish
  - [x] `docker ps` — Faqat ishlab turganlarni ko‘rish
  - [x] `docker ps -a` — Barcha (to‘xtagan) konteynerlarni ko‘rish
  - [x] `docker stop <id>` va `docker start <id>`
  - [x] `docker restart <id>`
  - [x] `docker rm <id>` va `docker rm -f <id>`
  - [x] `docker logs <id>` (`-f`, `--tail 100`)
  - [x] `docker exec -it <id> sh` yoki `bash` — Ishlab turgan konteyner ichiga kirish
  - [ ] `docker inspect <id>` — Konteynerning to‘liq JSON konfiguratsiyasini ko‘rish
  - [x] `docker stats` — Konteynerlarning CPU va RAM sarfini jonli ko‘rish
- [ ] Docker Imijlari (Images):
  - [ ] `docker images` — Mavjud imijlar ro‘yxati
  - [x] `docker pull <image>` va `docker push <image>`
  - [x] `docker rmi <image_id>` — Imijni o‘chirish
  - [x] `docker system prune -a --volumes` — Barcha keraksiz konteyner, tarmoq va imijlarni tozalash
- [ ] `Dockerfile` yozish (Professional uslub):
  - [x] `FROM` — Baza imij tanlash (Alpine, Debian-slim)
  - [x] `WORKDIR` — Ishchi papkani belgilash
  - [x] `COPY` va `ADD` farqi (nega doim `COPY` tanlanadi)
  - [x] `RUN` — Imij yaratish vaqtida buyruq bajarish
  - [x] **Kesh qatlamlari (Layer Caching) siri:** `requirements.txt` yoki `package.json`ni koddan oldin nusxalash nega build vaqtini 10 barobar tejaydi
  - [x] `CMD` va `ENTRYPOINT` farqi (Exec form `["executable", "param"]` vs Shell form)
  - [ ] `ENV` (konteyner ishlashida qoladi) va `ARG` (faqat build vaqtida kerak) farqi
  - [x] `EXPOSE` — Hujjatlashtirish porti
  - [x] `USER` — Xavfsizlik: Root emas, alohida `appuser` yaratib ishlatish
  - [ ] `HEALTHCHECK` — Konteyner sog‘lig‘ini tekshirish direktivasi
  - [x] `.dockerignore` fayli (node_modules, .git, .env kabilarni kirmasligini ta'minlash)
  - [ ] **Multi-stage Build:**
    - [ ] Nega kerak (Builder bosqichida kutubxonalarni kompilyatsiya qilib, yakuniy imijga faqat binarni olish)
    - [ ] Imij hajmini 1 GB dan 30 MB ga tushirish
- [ ] Docker Tarmoqlari (Networking):
  - [ ] Tarmoq turlari:
    - [ ] `bridge` — Standart izolyatsiyalangan tarmoq
    - [ ] `host` — Host mashina tarmog‘idan to‘g‘ridan-to‘g‘ri foydalanish
    - [ ] `none` — Tarmoqni butunlay uzish
    - [ ] `overlay` — Bir nechta serverlararo tarmoq (Swarm/K8s)
  - [ ] `docker network create my-net`
  - [x] Maxsus yaratilgan bridge tarmoqda **Docker Embedded DNS** ishlashi (konteynerlar IP emas, o‘z nomi orqali bog‘lanishi)
  - [x] Port Mapping: `-p 8088:80` (HostPort:ContainerPort)
  - [x] Nega ilova konteyner ichida `127.0.0.1` emas, `0.0.0.0` da tinglashi shartligi
- [x] Docker Ma'lumotlarni Saqlash (Storage):
  - [x] Konteynerning o‘chuvchan (ephemeral) tabiati
  - [x] **Bind Mounts (`-v ./data:/app/data`):** Host papkasini to‘g‘ridan-to‘g‘ri ulash (dasturlash uchun qulay, ruxsatlar bilan bog‘liq nozikliklar)
  - [x] **Named Volumes (`-v db_data:/var/lib/postgresql/data`):** Docker tomonidan boshqariladigan xavfsiz va tezkor joy (Production standarti)
  - [ ] `docker volume ls` va `docker volume inspect`
- [ ] Docker Compose:
  - [x] Docker Compose nima uchun kerak (ko‘p konteynerli ilovalarni bitta faylda boshqarish)
  - [ ] `docker-compose.yml` strukturasi (`services`, `networks`, `volumes`)
  - [ ] Bog‘liqliklar: `depends_on`
  - [x] `docker compose up -d` — Fon rejimida yoqish
  - [ ] `docker compose down` — To‘xtatish va tarmoqlarni tozalash
  - [ ] `docker compose down -v` — Volume'lari bilan birga o‘chirish
  - [ ] `docker compose ps` va `docker compose logs -f`
  - [ ] `docker compose up -d --build` — Kod o‘zgarganda qayta yig‘ib yoqish
  - [ ] Real loyiha: Nginx + Python API + PostgreSQL bazasini compose orqali bir tarmoqda bog‘lash

---

## 16-BOSQICH: Veb-Serverlar va Reverse Proxy (Nginx & Caddy)
- [ ] Veb-server va Reverse Proxy mental modeli:
  - [ ] Forward Proxy va Reverse Proxy farqlari
  - [ ] Nega dasturchining serverini (Node.js/Python) to‘g‘ridan-to‘g‘ri internetga ochish xavfli ekanligi
  - [ ] Reverse Proxy vazifalari: SSL Termination, Load Balancing, Caching, Static files, Rate limiting
- [ ] Nginx Konfiguratsiyasi:
  - [ ] Asosiy arxitektura: Master process va Worker processes
  - [ ] Fayllar joylashuvi: `/etc/nginx/nginx.conf`, `/etc/nginx/conf.d/` yoki `sites-available/` / `sites-enabled/`
  - [ ] `server` va `location` bloklari
  - [x] `listen 80;` va `server_name example.com;`
  - [x] Statik fayllarni tarqatish: `root /var/www/html;` va `index index.html;`
  - [ ] Reverse Proxy sozlash: `proxy_pass http://127.0.0.1:3000;`
  - [ ] Muhim proxy headerlar:
    - [ ] `proxy_set_header Host $host;`
    - [ ] `proxy_set_header X-Real-IP $remote_addr;`
    - [ ] `proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;`
    - [ ] `proxy_set_header X-Forwarded-Proto $scheme;`
  - [ ] `nginx -t` — Konfiguratsiya sintaksisini tekshirish
  - [x] `systemctl reload nginx` — Uzilishsiz yangilash
  - [ ] Xatoliklarni o‘rganish: 502 Bad Gateway, 504 Gateway Timeout, 403 Forbidden sabablari
- [ ] SSL/TLS va HTTPS:
  - [ ] Shifrlash qanday ishlaydi (HTTPS, TLS sertifikatlar)
  - [ ] Certificate Authority (CA) va Let's Encrypt
  - [ ] `certbot` yordamida Nginx uchun bepul SSL o‘rnatish va avtomatik yangilanishini (`cron/timer`) sozlash
- [ ] Caddy Server:
  - [ ] Caddy afzalliklari (avtomatik HTTPS, sodda `Caddyfile`)
  - [ ] Docker ichida Caddy bilan ishlash

---

## 17-BOSQICH: CI/CD Pipeline (GitHub Actions)
- [x] CI/CD Mental Modeli:
  - [x] **CI (Continuous Integration):** Kodni muntazam integratsiya qilish, avtomatik testlash va tekshirish (Linting, Unit tests, Security scan)
  - [x] **CD (Continuous Delivery):** Har qanday vaqtda bitta tugma bilan productionga chiqarishga tayyor holatda turish
  - [x] **CD (Continuous Deployment):** Barcha testlardan o‘tgan kodning serverga hech qanday qo‘l aralashuvisiz avtomatik deploy bo‘lishi
- [ ] GitHub Actions Arxitekturasi:
  - [x] Konfiguratsiya fayllari manzili: `.github/workflows/*.yml`
  - [ ] **Workflow:** Bitta umumiy avtomatlashtirish jarayoni
  - [ ] **Triggers (`on:`):**
    - [ ] `on: [push]`
    - [ ] `on: [pull_request]`
    - [ ] Aniq branchlar bo‘yicha: `branches: [main]`
    - [ ] `workflow_dispatch` (qo‘lda ishga tushirish tugmasi)
    - [ ] `schedule` (cron jadvali)
  - [ ] **Jobs:** Parallel yoki ketma-ket ishlaydigan vazifalar bloki (`runs-on: ubuntu-latest`)
  - [ ] **Steps:** Job ichidagi qadamma-qadam amallar
  - [ ] **Actions (`uses:`):** Jamiyat tomonidan yozilgan tayyor modullar (`actions/checkout@v4`, `actions/setup-python@v5`)
  - [ ] **Run (`run:`):** Terminalda oddiy bash buyruqlarini bajarish
- [ ] Xavfsizlik va Maxfiy Ma'lumotlar (Secrets):
  - [x] Nega API kalitlar va parollar gitga yozilmaydi
  - [x] GitHub Repository Secrets (`Settings ➔ Secrets and variables ➔ Actions`)
  - [ ] Ularni pipeline ichida ishlatish: `${{ secrets.SSH_PRIVATE_KEY }}`, `${{ secrets.DOCKER_PASSWORD }}`
- [ ] Kesh va Artefaktlar:
  - [ ] `actions/cache` — Bog‘liqliklarni (`npm install`, `pip install`) keshlab, pipeline tezligini oshirish
  - [ ] `actions/upload-artifact` va `download-artifact`
- [ ] Haqiqiy End-to-End DevOps Pipeline yaratish:
  - [ ] 1-qadam: Kodni gitdan yuklab olish (`checkout`)
  - [ ] 2-qadam: Testlarni yurgizish (agar test yiqilsa, pipeline to‘xtaydi)
  - [ ] 3-qadam: Docker imijni build qilish
  - [ ] 4-qadam: Imijni DockerHub yoki AWS ECR ga push qilish
  - [ ] 5-qadam: SSH orqali AWS EC2 serverga ulanib, yangi konteynerni ishga tushirish (Deploy)

---

## 18-BOSQICH: Cloud Infratuzilma (AWS)
- [ ] Bulutli hisoblash (Cloud Computing) asoslari:
  - [ ] IaaS (Infratuzilma — EC2), PaaS (Platforma — RDS), SaaS (Dasturiy ta'minot)
  - [ ] Shared Responsibility Model (AWS nimaga javobgar, siz nimaga javobgarsiz)
  - [x] Global Infratuzilma: Regions (Mintaqalar) va Availability Zones (AZs) arxitekturasi
- [ ] **IAM (Identity and Access Management) — Barcha xavfsizlik negizi:**
  - [ ] Root User (faqat hisob ochish va to‘lovlar uchun, doimiy ishlatish qat'iyan man etiladi)
  - [x] MFA (Multi-Factor Authentication) yoqish
  - [ ] IAM Users va IAM Groups
  - [x] **Least Privilege prinsipi:** Faqat ish uchun zarur bo‘lgan minimal ruxsatlarni berish
  - [ ] IAM Policies (JSON strukturasi: `Effect: Allow/Deny`, `Action`, `Resource`)
  - [ ] **IAM Roles:** Foydalanuvchiga emas, AWS xizmatlariga (masalan, EC2 serverga) beriladigan vaqtinchalik xavfsiz ruxsatnoma
- [ ] **VPC (Virtual Private Cloud) — Shaxsiy izolyatsiyalangan tarmoq:**
  - [ ] Shaxsiy tarmoq yaratish (`CIDR` masalan `10.0.0.0/16`)
  - [ ] **Public Subnet:** Internetga to‘g‘ridan-to‘g‘ri chiqa oladigan zona (Veb-serverlar uchun)
  - [ ] **Private Subnet:** Tashqi internetdan butunlay yopiq zona (Ma'lumotlar bazasi uchun)
  - [ ] **Internet Gateway (IGW):** VPC'ni global internetga ulovchi eshik
  - [ ] **NAT Gateway:** Private subnetdagi serverlar internetga chiqishi mumkin, lekin internetdan ularga to‘g‘ridan-to‘g‘ri ulanib bo‘lmaydigan qilib sozlash
  - [ ] **Route Tables (Marshrutlar jadvali):** Subnetlar qaysi darvoza (IGW yoki NAT) orqali chiqishini belgilash
  - [ ] **Security Groups:** Server darajasidagi Stateful firewall (qaysi port va qaysi IP lardan kirish mumkinligini belgilash)
  - [ ] **Network ACLs (NACL):** Subnet darajasidagi Stateless firewall
- [ ] **EC2 (Elastic Compute Cloud) — Virtual Serverlar:**
  - [x] Instansiya turlari: General Purpose (t3, t4g), Compute Optimized (c6), Memory Optimized (r6)
  - [ ] AMI (Amazon Machine Image): Ubuntu, Amazon Linux
  - [x] SSH Key Pair yaratish va ulanish
  - [ ] **User Data:** Server birinchi yoqilganda avtomat bajariladigan bash skript (Docker, Nginx o‘rnatish)
  - [x] Elastic IP (Doimiy statik ommaviy IP)
  - [ ] **EBS (Elastic Block Store):** EC2 serverning virtual qattiq diski (gp3, io2), snapshot (zaxira nusxa) olish
- [ ] **S3 (Simple Storage Service) — Obyektli xotira:**
  - [ ] Fayl tizimi emas, kalit-qiymat ko‘rinishidagi cheksiz sig‘imli xotira
  - [ ] Bucket va Objects tushunchasi
  - [ ] S3 Bucket ruxsatlari (Block Public Access, Bucket Policy)
  - [ ] Statik veb-saytlarni S3 da tekinga host qilish
  - [ ] Versiyalash (Versioning) va hayot sikli (Lifecycle rules — arxivga o‘tkazish)
- [ ] **ECR (Elastic Container Registry):**
  - [ ] Xususiy Docker imijlar omborini ochish
  - [ ] Docker login va imijlarni ECR ga push qilish
- [ ] **ECS (Elastic Container Service):**
  - [ ] Docker konteynerlarini klasterda boshqarish
  - [ ] Task Definition (Konteyner blueprint'i: RAM, CPU, Port, Image)
  - [ ] Service (Ilova nusxalarini doimiy ushlab turish)
  - [ ] **AWS Fargate:** Server boshqaruvisiz (Serverless) konteyner yurgizish
- [ ] **Load Balancing va DNS:**
  - [ ] **ALB (Application Load Balancer):** HTTP/HTTPS (7-qatlam) trafikni taqsimlash, Path-based routing
  - [ ] Target Groups va Health Checks
  - [ ] **Route 53:** Global DNS xizmati, domenlarni bog‘lash
- [ ] **Monitoring va Xarajat:**
  - [ ] CloudWatch Metrics (CPU, Disk, Network)
  - [ ] CloudWatch Alarms (Server qizib ketsa ogohlantirish)
  - [ ] CloudWatch Logs (Ilova loglarini jamlash)
  - [ ] AWS Budgets: 0$ dan oshib ketmasligi uchun ogohlantirish (Alert) qo‘yish

---

## 19-BOSQICH: Infratuzilma Kod Sifatida (Terraform - IaC)
- [ ] IaC (Infrastructure as Code) falsafasi:
  - [x] Konsolda tugmalarni bosish nega professional emas (xatolar, takrorlab bo‘lmaslik)
  - [ ] Deklarativ (Declarative — "Menga nima kerakligini aytaman") va Imperativ (Imperative — "Qanday qilishni buyuraman") farqi
  - [ ] Infratuzilmani Gitda xuddi kod kabi versiyalash
- [ ] Terraform Asoslari va Sintaksisi (HCL — HashiCorp Configuration Language):
  - [ ] `providers` — Qaysi bulut bilan ishlash (`provider "aws" { region = "eu-north-1" }`)
  - [ ] `resources` — Yaratiladigan resurslar (`resource "aws_instance" "web" { ... }`)
  - [ ] `data` — Mavjud ma'lumotlarni o‘qib olish
  - [ ] `variables` — O‘zgaruvchilar (`variables.tf` va `terraform.tfvars`)
  - [ ] `outputs` — Natijalarni ekranga chiqarish (masalan, yaratilgan server IP manzili)
  - [ ] `locals` — Ichki hisoblangan o‘zgaruvchilar
- [ ] Asosiy ishchi sikl (Core Workflow):
  - [x] `terraform init` — Provayder plaginlarini yuklab olish va muhitni tayyorlash
  - [ ] `terraform fmt` — Kodni chiroyli formatlash
  - [ ] `terraform validate` — Sintaksis xatolarini tekshirish
  - [ ] `terraform plan` — Nimalar yaratilishi, o‘zgarishi yoki o‘chirilishini oldindan ko‘rish
  - [x] `terraform apply` — Infratuzilmani real bulutda yaratish
  - [ ] `terraform destroy` — Barcha yaratilgan resurslarni bitta buyruq bilan o‘chirish
- [ ] Holat fayli (Terraform State):
  - [ ] `terraform.tfstate` fayli nima va u real dunyo bilan kodni qanday bog‘laydi
  - [ ] Nega state faylni hech qachon gitga yuklash mumkin emas (maxfiy parollar bo‘ladi)
  - [ ] **Remote State (Masofaviy holat):** State faylni AWS S3 da saqlash
  - [ ] **State Locking:** DynamoDB orqali ikki muhandis bir vaqtda `apply` qilib tizimni buzmasligini ta'minlash
- [ ] Modullar (Modules):
  - [ ] Qayta ishlatiluvchi bloklar yaratish
  - [ ] Ochiq Terraform Registry modullaridan foydalanish (VPC moduli misolida)
- [ ] Amaliy loyiha:
  - [ ] Terraform orqali AWS da noldan VPC + Security Group + EC2 (Docker o‘rnatilgan) ko‘tarish

---

## 20-BOSQICH: Konfiguratsiya Boshqaruvi (Ansible)
- [ ] Konfiguratsiya boshqaruvi nima:
  - [x] 50 ta serverga bir vaqtda xavfsizlik sozlamalari yoki yangilanishlarni kiritish zarurati
  - [ ] Agentli (Puppet, Chef) va Agentsiz (Agentless — Ansible) farqi
  - [ ] Ansible qanday qilib oddiy **SSH** orqali ishlashi
  - [ ] **Idempotentlik prinsipi:** Buyruqni 1 marta bajarasizmi yoki 100 marta — natija bir xil bo‘lishi va ortiqcha o‘zgarish qilmasligi
- [ ] Ansible Strukturasi:
  - [ ] **Inventory (`hosts`):** Serverlar ro‘yxati va guruhlari (`[web]`, `[db]`)
  - [ ] **Ad-hoc buyruqlar:** Tezkor bir martalik amallar (`ansible all -m ping`, `ansible web -m apt -a "name=curl state=present"`)
  - [ ] **Playbook:** YAML formatidagi ssenariylar (`playbook.yml`)
  - [ ] `hosts: web`, `become: yes` (sudo huquqi)
- [ ] Asosiy modullar:
  - [ ] `apt` / `pacman` / `dnf` — Paketlarni boshqarish
  - [ ] `copy` — Fayllarni serverga tashlash
  - [ ] `template` — Jinja2 shablonlari orqali dinamik fayllar yaratish (o‘zgaruvchilar bilan)
  - [ ] `service` / `systemd` — Xizmatlarni yoqish va boshqarish
  - [ ] `user` — Foydalanuvchilar ochish
  - [ ] `lineinfile` — Konfiguratsiya fayllarining aniq qatorini o‘zgartirish
  - [ ] `command` / `shell` — Maxsus buyruqlarni yurgizish
- [ ] Handlers:
  - [ ] Faqat konfiguratsiya fayli o‘zgargandagina Nginx'ni qayta yuklash (`notify: restart nginx`)
- [ ] Ansible Roles:
  - [ ] Katta loyihalarni tartibli modullarga ajratish (`tasks/`, `handlers/`, `templates/`, `vars/`)

---

## 21-BOSQICH: Kubernetes (K8s) Asoslari
- [x] Nega Dockerning o‘zi yetarli emas?
  - [x] Konteyner yiqilsa qayta ko‘tarish, yuklama oshganda avtomat ko‘paytirish (Autoscaling), serverlar orasida taqsimlash zarurati
- [ ] Kubernetes Arxitekturasi:
  - [ ] **Control Plane (Boshqaruv tuguni / Master Node):**
    - [ ] `kube-apiserver` — Barcha buyruqlarni qabul qiluvchi markaziy eshik
    - [ ] `etcd` — Klaster holatini saqlovchi kalit-qiymatli xotira
    - [ ] `kube-scheduler` — Qaysi pod qaysi serverga tushishini hal qiluvchi miya
    - [ ] `kube-controller-manager` — Holatni nazorat qiluvchi (o‘lganlarni tiriltiruvchi)
  - [ ] **Worker Nodes (Ishchi tugunlar):**
    - [ ] `kubelet` — Master bilan gaplashuvchi va konteynerlarni nazorat qiluvchi agent
    - [ ] `kube-proxy` — Tarmoq qoidalari va xizmatlararo aloqani boshqaruvchi
    - [ ] Container Runtime (containerd, CRI-O)
- [ ] Asosiy K8s Obyektlari (Manifests):
  - [x] **Pod:** K8s dagi eng kichik atomik birlik (ichida 1 yoki undan ortiq konteyner bo‘ladi, bitta IP va bitta tarmoqni bo‘lishadi)
  - [ ] **ReplicaSet:** Podlarning aniq nusxalar sonini (replicas) ushlab turish
  - [ ] **Deployment:** Eng keng tarqalgan boshqaruvchi (Declarative updates, Rolling Update va Rollback imkoniyatlari)
  - [ ] **Service (Tarmoq):**
    - [ ] `ClusterIP` — Faqat klaster ichida ko‘rinadigan IP (standart)
    - [ ] `NodePort` — Har bir tugunning portini tashqariga ochish (30000–32767)
    - [ ] `LoadBalancer` — Bulut provayderidan (AWS) real tashqi yuk taqsimlagich olish
  - [ ] **Ingress va Ingress Controller:** Bitta kirish nuqtasi orqali URL bo‘yicha turli servicelarga yo‘naltirish (Nginx Ingress)
  - [ ] **ConfigMap** (ochiq konfiguratsiyalar) va **Secret** (shifrlangan parollar)
  - [ ] **PersistentVolume (PV)** va **PersistentVolumeClaim (PVC)** — K8s da ma'lumotlarni saqlab qolish
- [ ] `kubectl` — K8s boshqaruv pulti:
  - [x] `kubectl get nodes` va `kubectl get pods -A`
  - [ ] `kubectl apply -f deployment.yaml` — Obyektni yaratish/yangilash
  - [ ] `kubectl describe pod <name>` — Nosozliklarni tergov qilish (Events)
  - [ ] `kubectl logs <pod_name>` (`-f`, `-c container_name`)
  - [ ] `kubectl exec -it <pod_name> -- sh`
  - [ ] `kubectl delete -f deployment.yaml`
- [ ] Lokal klaster vositalari:
  - [ ] Minikube yoki K3s bilan lokal kompyuterda klaster boshqarish

---

## 22-BOSQICH: Monitoring, Logging va Incident Management
- [ ] Observability (Kuzatuvchanlik)ning 3 ta ustuni:
  - [x] **Metrics:** Sonli ko‘rsatkichlar (CPU %, RAM MB, Requests per second)
  - [x] **Logs:** Matnli hodisalar yozuvi (Timestamp, Log level, Message)
  - [ ] **Traces:** So‘rovning mikroxizmatlar orasidagi butun yo‘lini kuzatish
- [ ] **Monitoring (Prometheus & Grafana):**
  - [x] **Prometheus:** Pull-based (tortib oluvchi) vaqt seriyali ma'lumotlar bazasi
  - [ ] Exporters: `node_exporter` (Linux server metrikalari), `cAdvisor` (Docker konteyner metrikalari)
  - [ ] PromQL (Prometheus Query Language) asoslari
  - [x] **Grafana:** Metrikalarni chiroyli grafik va dashboardlarga aylantirish
  - [ ] Alerting: Tizim buzilganda Telegram yoki Slack ga ogohlantirish yuborish
- [ ] **Markazlashgan Loglar (Centralized Logging):**
  - [ ] Nega har bir serverga kirib `tail -f` qilish yaramaydi
  - [ ] **PLG steki (Zamonaviy va yengil):**
    - [ ] Promtail / Fluentbit (Log yig‘uvchi agent) ➔ Loki (Loglar bazasi) ➔ Grafana (Vizual qidiruv)
  - [ ] **ELK steki (Klassik):**
    - [ ] Elasticsearch, Logstash/Filebeat, Kibana
- [ ] Ishlab chiqarish Madaniyati (Production Operations):
  - [ ] **SLA, SLO, SLI** tushunchalari (Xizmat sifati va uptime kafolatlari)
  - [ ] **MTTR (Mean Time to Resolution):** Xatolik chiqqanda uni tuzatishgacha ketgan o‘rtacha vaqt
  - [ ] **Post-Mortem madaniyati:** Avariyadan keyin aybdorni qidirmasdan, tizim boshqa hech qachon xuddi shu sabab bilan yiqilmasligi uchun tahlil o‘tkazish va hujjatlashtirish

---

## 🏁 YAKUNIY BOSQICH: JUNIOR DEVOPS PORTFOLIO LOYIHASI
Ushbu ro‘yxatdagi barcha bilimlarni bitta real loyihada birlashtiring:
- [ ] 1. Python yoki Node.js veb-ilova va PostgreSQL bazasini tayyorlash.
- [ ] 2. Xavfsiz, Multi-stage `Dockerfile` yozish (non-root user bilan).
- [ ] 3. Terraform orqali AWS da VPC, Subnets, Security Group va EC2 serverini avtomat ko‘tarish.
- [ ] 4. Ansible orqali EC2 serverga Docker o‘rnatish va xavfsizlikni sozlash.
- [ ] 5. GitHub Actions orqali to‘liq CI/CD qurish: kod o‘zgarsa, test ➔ build ➔ AWS EC2 ga avtomat reliz.
- [ ] 6. Nginx + SSL bilan domenni ulab, HTTPS qilish.
- [ ] 7. Prometheus va Grafana orqali serverni monitoring qilish.
- [ ] 8. GitHub'da to‘liq va chiroyli `README.md` arxitektura diagrammasi bilan portfolio chiqarish.


---

## ⏳ JUNIOR DEVOPS 35 KUNLIK SHARTNOMA VA VAQT DEDLAYNI (DEADLINE)

* **Boshlangan sana va vaqt:** `2026-10-21 22:30:00 (+05:00)`
* **Tugash sanasi va vaqti (DEDLAYN):** `2026-11-25 22:30:00 (+05:00)`
* **Jami berilgan muddat:** **Aniq 35 kun (840 soat)**

---

### 35 KUNLIK TAHMINNING ANIQ ARXITEKTURA ASOSI (Hisob-kitob):

Nega aynan 35 kun? Chunki Sanjar yo‘lning 35-40% qismini allaqachon bosib o‘tgan (Arch Linux, Systemd, Git, AWS asosiy ulanish). Qolgan 60-65% amaliyot quyidagi qat'iy bloklarga bo‘lindi:

1. **1 – 5 kunlar (5 kun) — Tarmoq va Tizim Diagnostikasi:**
   * `ss`, `curl`, `netstat`, `iptables`, `umask`, `SUID/SGID`, xotira va disk tahlili.
2. **6 – 12 kunlar (7 kun) — Docker Chuqur Amaliyot:**
   * Multi-stage build, Docker Compose, Volume va Network Namespace, `mb-platform` loyihasini to‘liq konteynerlash.
3. **13 – 18 kunlar (6 kun) — CI/CD Avtomatlashtirish:**
   * GitHub Actions orqali: Push ➔ Test ➔ Docker Build ➔ AWS EC2 (`study` serveriga) avtomat deploy.
4. **19 – 27 kunlar (9 kun) — AWS Cloud & Terraform (IaC):**
   * AWS VPC, Subnets, Security Groups, IAM, S3 va bularni Terraform kodi orqali avtomat ko‘tarish/o‘chirish.
5. **28 – 33 kunlar (6 kun) — Kubernetes (K8s) & Monitoring:**
   * K8s Pod, Deployment, Service, Ingress va Prometheus + Grafana dashboardlari.
6. **34 – 35 kunlar (2 kun) — Yakuniy Sinov & Hisobot:**
   * To‘liq portfolio loyihasini auditdan o‘tkazish, checklistni 100% yopish va natijani qabul qilish.

> **QAT'IY VA'DA:** 2026-yil 25-noyabr soat 22:30 da ushbu ro‘yxat bo‘yicha to‘liq hisobot topshiriladi!

---

## 📋 35-KUN YAKUNIY HISOBOTI (2026-11-25)

**Umumiy natija:** 834 banddan **480** tasi bajarildi (**57.6%**). 23 bosqichdan **9** tasi 100% yopildi.

| Qism | Bajarildi | Foiz |
|---|---|---|
| Linux poydevori (0–9-bosqichlar) | 340 / 371 | ~92% |
| DevOps vositalari (10–22-bosqichlar) | 140 / 463 | ~30% |

### Reja va haqiqat

| Kunlar | Reja | Natija |
|---|---|---|
| 1–5 | Tarmoq va diagnostika | ✅ 9-bosqich 100% · ⚠️ 10-bosqich 44% |
| 6–12 | Docker chuqur amaliyot | ⚠️ 58.5% · incident-4 boshlandi |
| 13–18 | CI/CD (GitHub Actions) | ❌ 23% |
| 19–27 | AWS + Terraform | ❌ 12% / 11% |
| 28–33 | Kubernetes + Monitoring | ❌ 12.5% / 14% |
| 34–35 | Portfolio audit | ❌ Portfolio loyiha hali yo‘q |

### Xulosa
* **Kuchli tomon:** Linux poydevori puxta. Ruxsatlar, jarayonlar, disk, paketlar va tarmoq labs va incidentlar bilan mustahkamlangan.
* **Bo‘shliq:** reja poydevorni "35–40% tayyor" deb hisoblagan edi. Amalda vaqtning ko‘p qismi aynan poydevorga ketdi, shuning uchun cloud qismi deyarli boshlanmadi.
* **Signal:** 2026-11-09 dan 2026-11-25 gacha 16 kun commit bo‘lmadi.
* **Tuzatish:** 8-bosqich (Systemd) avvalgi commitda "yopildi" deb yozilgan, haqiqiy holati 34%.

### Keyingi yo‘nalish
Yangi qat'iy dedlayn qo‘yilmaydi. Ketma-ketlik: **Docker Bootcamp (`docker-bootcamp/`) → incident-4 → CI/CD → portfolio loyiha.**
