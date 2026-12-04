#!/bin/bash
set -e

APP_PASS=$(cat /run/secrets/db_app_password)

mariadb -u root -p"$(cat /run/secrets/db_root_password)" <<-EOSQL
    CREATE USER IF NOT EXISTS '${MARIADB_APP_USER}'@'%' IDENTIFIED BY '${APP_PASS}';
    GRANT SELECT, INSERT, UPDATE, DELETE ON \`${MARIADB_DATABASE}\`.* TO '${MARIADB_APP_USER}'@'%';
    FLUSH PRIVILEGES;
EOSQL

# Dale permisos de ejecución con 
# chmod +x init/01-create-users.sh