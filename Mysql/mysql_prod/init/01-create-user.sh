#!/bin/bash
set -e

APP_PASS=$(cat /run/secrets/db_app_password)

mysql -u root -p"$(cat /run/secrets/db_root_password)" <<-EOSQL
    CREATE USER IF NOT EXISTS '${MYSQL_APP_USER}'@'%' IDENTIFIED BY '${APP_PASS}';
    GRANT SELECT, INSERT, UPDATE, DELETE ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_APP_USER}'@'%';
    FLUSH PRIVILEGES;
EOSQL

# Recuerda darle permisos de ejecución antes de levantar: 
# chmod +x init/01-create-users.sh.
