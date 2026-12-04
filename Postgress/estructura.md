# Estructura para el desarrollador
```
postgres-local/
├── .env
├── .gitignore
├── postgres.yml
└── init/
    └── 01-init.sql   # (Opcional) Extensiones como uuid-ossp o pgcrypto
```

# Estructura de produccion

``` 
postgres-prod/
├── .env
├── .gitignore
├── postgres-prod.yml
├── secrets/
│   ├── pg_superuser_password.txt   # chmod 600, sin salto de línea
│   └── pg_app_password.txt         # chmod 600, sin salto de línea
├── conf/
│   └── postgresql.conf             # Parámetros de rendimiento (shared_buffers, etc.)
└── init/
    └── 01-create-app-user.sh       # Crea usuario restringido desde /run/secrets/ (chmod +x)
``` 


## Comandos esenciales de PostgreSQL en Docker
### Entrar a la consola psql:

```Bash
docker exec -it postgres_local psql -U postgres -d mi_app_db
``` 

### Backup comprimido (formato custom .dump, el más rápido y flexible para restaurar):

```Bash
docker exec postgres_prod pg_dump -U pg_admin -Fc app_produccion > backup_pg.dump

```
### Restaurar un backup .dump:

```Bash
docker exec -i postgres_prod pg_restore -U pg_admin -d app_produccion --clean --if-exists < backup_pg.dump
```

### Restaurar un backup texto plano .sql:

```Bash
docker exec -i postgres_local psql -U postgres -d mi_app_db < backup.sql
```