#!/bin/bash
set -e

service mysql start

until mysqladmin ping --silent; do
  echo "Esperando a MySQL..."
  sleep 1
done

mysql --user=root -e "CREATE DATABASE IF NOT EXISTS $MYSQL_DATABASE;"
mysql --user=root -e "CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';"
mysql --user=root -e "GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';"
mysql --user=root -e "FLUSH PRIVILEGES;"

echo "MySQL listo y escuchando en el puerto 3306"
tail -f /var/log/mysql/error.log
