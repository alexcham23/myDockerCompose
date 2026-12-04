## Estructura de carpeta para produccion
```
mysql-prod/
├── secrets/
│   ├── db_root_password.txt   # Permisos chmod 600
│   └── db_user_password.txt   # Permisos chmod 600
├── conf.d/
│   └── my.cnf
└── mysql-prod.yml
``` 
## Estructura de carpeta para desarrollo

```
mysql-local/
├── .env
├── docker-compose.yml
├── conf.d/
│   └── my.cnf
└── init/
    └── 01-init.sql   # (Opcional) Scripts iniciales
```