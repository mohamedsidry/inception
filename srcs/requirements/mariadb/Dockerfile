FROM alpine:3.23

RUN apk add --no-cache mariadb mariadb-client

COPY ./tools/init_db.sh /init_db.sh
COPY ./conf/my.cnf /etc/my.cnf.d/my.cnf


RUN mkdir -p /var/lib/mysql && \
    mkdir -p /run/mysqld && \
    chown -R mysql:mysql /var/lib/mysql && \
    chown -R mysql:mysql /run/mysqld && \
    chmod +x /init_db.sh

EXPOSE 3306

ENTRYPOINT ["/init_db.sh"]
