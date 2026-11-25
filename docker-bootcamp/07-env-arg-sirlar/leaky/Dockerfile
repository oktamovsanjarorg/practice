FROM alpine:3.20
ARG DB_PASSWORD
# "Parolni faylga yozib, keyin o'chirib tashlayman. Imijda qolmaydi-ku!"
RUN echo "db_password=$DB_PASSWORD" > /tmp/db.conf && echo "migratsiya bajarildi" && rm /tmp/db.conf
CMD ["echo", "Men xavfsizman (deb o'ylayman)"]
