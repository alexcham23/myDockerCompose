# Estructura del Desarrollador
``` 
valkey-local/
├── .env
├── .gitignore
└── valkey.yml
``` 

# Estructura de produccion

```
valkey-prod/
├── .env
├── .gitignore
├── valkey-prod.yml
├── secrets/
│   ├── valkey_admin_password.txt   # chmod 600, sin salto de línea
│   └── valkey_app_password.txt     # chmod 600, sin salto de línea
└── conf/
    └── valkey.conf                 # Configuración de memoria, persistencia y red
```


## Comandos útiles y URI de conexión

### URI de conexión en producción (Node.js ioredis / redis / Python):

```Plaintext
redis://app_backend:TU_CLAVE_APP@valkey:6379
```

### Entrar a la consola interactiva (valkey-cli):

```Bash
# En local
docker exec -it valkey_local valkey-cli -a "Valkey_Local2026!"

# En producción (autenticando con usuario ACL)
docker exec -it valkey_prod valkey-cli --user admin --pass "$(cat secrets/valkey_admin_password.txt)"
```

### Forzar un respaldo instantáneo en disco (BGSAVE):

```Bash
docker exec valkey_prod valkey-cli --user admin --pass "$(cat secrets/valkey_admin_password.txt)" BGSAVE
``` 

(Esto genera el archivo /data/dump.rdb dentro del volumen valkey_prod_data sin bloquear las operaciones de los clientes).