# 01 · Konteyner bu jarayon

**Bitta g'oya:** konteyner kichik virtual mashina emas. U oddiy Linux jarayoni, faqat yadro unga "ko'zoynak" taqib qo'ygan: namespaces nimani ko'rishini, cgroups esa qancha resurs olishini cheklaydi.

## Nega bu muhim
"Konteyner = VM" deb o'ylagan odam keyinchalik signallar, PID 1, resurs limitlari va xavfsizlik masalalarida adashadi. Konteyner jarayon ekanini o'z ko'zing bilan ko'rsang, keyingi modullarning hammasi mantiqqa aylanadi.

## Mental model
```
 HOST (bitta yadro)
 ├── systemd (PID 1)
 ├── sshd
 └── containerd-shim
      └── sleep 3600   ← host'da PID 48213, konteyner ichida PID 1
```
Bitta jarayonning ikkita PID'i bor: host'dagi haqiqiy PID va PID namespace ichidagi PID.

## Ko'r va takrorla
```bash
docker run -d --name demo alpine sleep 600     # -d: fonda ishlat
docker ps                                       # ishlayotganlar
docker exec demo ps                             # ichkaridan: sleep PID 1
docker inspect -f '{{.State.Pid}}' demo         # host'dagi PID
ps -o pid,user,cmd -p "$(docker inspect -f '{{.State.Pid}}' demo)"
sudo ls -l /proc/"$(docker inspect -f '{{.State.Pid}}' demo)"/ns   # namespaces
docker rm -f demo

docker run alpine sh -c 'exit 7'; echo "exit kod: $?"   # konteyner jarayon kabi exit kod qaytaradi
docker ps -a                                    # to'xtagan konteyner hali ham bor!
```

## 🎯 Vazifalar
1. `alpine` imijidan `bc01-sleeper` nomli konteynerni fonda ishga tushir. U `sleep 3600` bajarsin.
2. `javoblar.txt` faylini ochib, `bc01-sleeper` jarayonining **host'dagi PID**ini (`HOST_PID`) va **konteyner ichidagi PID**ini (`INSIDE_PID`) yoz.
3. `bc01-exit` nomli konteyner yarat. U ishga tushib darhol **3** kodi bilan chiqsin. Uni o'chirma.

## 🧠 O'zingni tekshir
1. Nega konteyner VM'dan tezroq ishga tushadi? "Yengil" degan so'zni ishlatmasdan tushuntir.
2. Konteyner ichidagi PID 1 o'lsa, konteynerga nima bo'ladi? Nega?
3. `docker ps` bilan `docker ps -a` farqi nima? To'xtagan konteyner diskda nimani saqlab turadi?

## ✅ Topshirish
`./bootcamp.sh verify 01`
