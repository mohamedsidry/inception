FROM alpine:3.23


RUN apk add --no-cache php php-fpm php-mysqli \
    php-json  php-curl  php-dom  php-exif php-fileinfo \
    php-mbstring php-openssl php-xml php-zip php-phar \
    php-iconv php-session \
    curl 

#RUN mkdir -p /var/www/html && \
#    chown -R www-data:www-data /var/www/html

RUN curl -o /usr/local/bin/wp  https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x /usr/local/bin/wp

COPY ./tools/init_wp.sh /init_wp.sh

RUN  chmod +x /init_wp.sh


EXPOSE 9000


ENTRYPOINT ["/init_wp.sh"]
