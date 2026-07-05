#!/bin/sh

DB_PASSWORD=$(cat /run/secrets/db_password)
DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

# initialize database for the first time .
init_mariadb () {
    echo "Initializing mariadb ..."
    if [ ! -d "/var/lib/mysql/mysql" ]; then
        mariadb-install-db --user=mysql --datadir=/var/lib/mysql
        mariadbd --user=mysql --skip-networking &
        while ! mariadb-admin -u root ping --silent; do
            sleep 1;
        done
        mariadb -e "DROP USER IF EXISTS ''@'localhost';"
        mariadb -e "DROP USER IF EXISTS ''@'$(hostname)';"
        mariadb -e "CREATE DATABASE $MYSQL_DATABASE;"
        mariadb -e "CREATE USER '$MYSQL_USER'@'%' IDENTIFIED BY '$DB_PASSWORD';"
        mariadb -e "GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';"
        mariadb -e "FLUSH PRIVILEGES;"
        mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$DB_ROOT_PASSWORD';"
        mariadb-admin -u root -p"$DB_ROOT_PASSWORD" shutdown
    fi
    echo "Initializing mariadb done ."
}

# Run databse server
start_mariadb() {
    echo "Running mariadb ..."
    exec mariadbd --user=mysql
}

init_mariadb
start_mariadb