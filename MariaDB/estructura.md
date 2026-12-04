# Estructura de desarrollo
```
mariadb-local/
├── .env
├── .gitignore
├── mariadb.yml
├── conf.d/
│   └── my.cnf
└── init/
    └── 01-init.sql   # (Opcional) Scripts iniciales
``` 

# Estructura de produccion

```
mariadb-prod/
├── .env
├── .gitignore
├── mariadb-prod.yml
├── secrets/
│   ├── db_root_password.txt   # chmod 600, sin salto de línea
│   └── db_app_password.txt    # chmod 600, sin salto de línea
├── conf.d/
│   └── my.cnf
└── init/
    └── 01-create-users.sh     # Ejecutado 1 sola vez al crear el volumen (chmod +x)
``` 


## Comandos esenciales de MariaDB

### Entrar a la consola interactiva:

```Bash
docker exec -it mariadb_local mariadb -u root -p
```

### Crear respaldo comprimido:

```Bash
docker exec mariadb_prod mariadb-dump -u root -p"$(cat secrets/db_root_password.txt)" --single-transaction app_produccion | gzip > backup_mariadb.sql.gz
```

### Restaurar respaldo:

```Bash
gunzip < backup_mariadb.sql.gz | docker exec -i mariadb_prod mariadb -u root -p"$(cat secrets/db_root_password.txt)" app_produccion
``` 