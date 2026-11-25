# 🎫 INC-1818: Notes servisi ishlamayapti (P1)

**Kimdan:** Product Owner
**Holat:** Kechagi deploy'dan beri servis ochilmayapti. Deploy'ni ishdan ketgan junior qilgan, unga bog'lanib bo'lmaydi.

> "Lokal kompyuterimda ishlagan edi" (junior, oxirgi xabar)

**Kutilgan natija:**
- `docker compose up -d --build` bo'sh holatdan bir urinishda ishga tushadi
- `curl localhost:8818/api/notes` ishlaydi
- Barcha servislar `healthy` holatda
- Server qayta deploy qilinganda (`down` → `up`) ma'lumotlar yo'qolmaydi

**Qoidalar:**
- `api/app.py` ga tegma: kod to'g'ri, muammo infratuzilmada
- Port (8818) va servis nomlari (`db`, `api`, `web`) o'zgarmaydi
- Har bir topilgan muammoni pastdagi jurnalga yoz: **simptom → qanday topding → sabab → tuzatish**

## Tergov jurnali
1.
2.
3.
4.
5.
