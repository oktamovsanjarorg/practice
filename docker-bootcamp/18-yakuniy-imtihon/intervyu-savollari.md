# 🎤 Docker intervyu savollari

Har bir savolga **ovoz chiqarib** 1–2 daqiqa javob ber. Javobni yozma, gapir. Javobing ichida **misol yoki buyruq** bo'lmasa, javob to'liq emas.
Belgilash: ✅ bemalol · 🟡 ikkilanib · ❌ bilmadim. ❌ bo'lganlar uchun mos modulga qayt.

## Junior (bular albatta so'raladi)
1. Konteyner va virtual mashina farqi nima? Namespaces va cgroups nima qiladi? *(01, 13)*
2. Image va container farqi nima? Container o'chirilganda uning ichidagi o'zgarishlar qayerga ketadi? *(01, 02)*
3. `docker run -d -p 8080:80 --name web -v data:/data nginx` buyrug'ining har bir qismini tushuntir. *(01, 11, 12)*
4. `CMD` va `ENTRYPOINT` farqi nima? Exec form va shell form-chi? *(06)*
5. `COPY` va `ADD` farqi nima? Qaysi birini va nega ishlatasan? *(05)*
6. `ENV` va `ARG` farqi nima? *(07)*
7. Layer caching qanday ishlaydi? Dockerfile'da buyruqlar tartibi nega muhim? *(08)*
8. Multi-stage build nima va qanday foyda beradi? *(09)*
9. Volume va bind mount farqi nima? Production'da qaysi biri ishlatiladi? *(11)*
10. Konteyner ichidagi ilova ishlayapti, lekin brauzerdan ochilmayapti. Qadamma-qadam qanday tekshirasan? *(03, 12)*
11. `docker compose down` va `down -v` farqi nima? *(14)*
12. `.dockerignore` nima uchun kerak? *(05)*

## Middle'ga yaqin (seni ajratib turadigan savollar)
13. `docker stop` aslida nima qiladi? Nega ba'zi konteynerlar to'xtashi uchun 10 soniya ketadi? *(04, 06)*
14. Exit kod 137 va 143 nimani bildiradi? OOM'ni SIGKILL'dan qanday farqlaysan? *(04, 13)*
15. PID 1 muammosi nima? `--init` / `tini` nima uchun kerak? *(04, 06)*
16. Konteynerlar bir-birini nomi orqali qanday topadi? Nega standart bridge'da bu ishlamaydi? *(12)*
17. `depends_on` nimani kafolatlaydi va nimani kafolatlamaydi? *(15)*
18. HEALTHCHECK nima beradi? `unhealthy` konteynerni Docker o'zi qayta ishga tushiradimi? *(10, 15)*
19. Konteynerni root'da ishlatish nega xavfli? Uni qattiqlashtirishning 4 ta usulini ayt. *(10)*
20. Imijga sir tushib qoldi va registry'ga push qilindi. Nima qilasan? Bunga qanday yo'l qo'ymaslik mumkin? *(07)*
21. Tag va digest farqi nima? Nega production'da `latest` ishlatilmaydi? *(02, 16)*
22. Imij hajmini qanday kichraytirasan? Kamida 5 ta usul ayt. *(08, 09)*
23. Restart siyosatlari qanday? `always` va `unless-stopped` farqi nima? *(04)*
24. Ishlab turgan Postgres konteynerini qanday backup qilasan? *(11)*
25. Konteyner RAM limitga yetsa nima bo'ladi? CPU limitga yetsa-chi? *(13)*

## Amaliy vaziyatlar (whiteboard / jonli terminal)
26. "API bazaga ulana olmayapti: `connection refused`." Birinchi 5 ta buyrug'ing qanday bo'ladi?
27. "Har deploy'dan keyin foydalanuvchilar 10 soniya 502 olishadi." Sababi nima bo'lishi mumkin?
28. "Disk to'lib qoldi, `/var/lib/docker` 80 GB." Nima qilasan? (`docker system df`, `prune`, log rotatsiyasi)
29. "CI'da build har safar 6 daqiqa ketyapti." Qanday tezlashtirasan?
30. "Konteyner lokal kompyuterda ishlaydi, serverda `exec format error` beradi." Sababi nima? (arm64 vs amd64, `--platform`)
31. "Konteyner yaratgan fayllarni host'da o'chira olmayapman: Permission denied." Nega shunday bo'ladi?
32. "Docker'da ochilgan port UFW'da yopiq bo'lsa ham internetdan ochilyapti." Sababi nima va qanday tuzatiladi?

## Chuqur (bonus)
33. `docker run` dan keyin Client → dockerd → containerd → runc zanjirida nima sodir bo'ladi?
34. OverlayFS'da lowerdir, upperdir va merged nima? Copy-on-write qanday ishlaydi?
35. Rootless Docker nima va qanday cheklovlari bor?
