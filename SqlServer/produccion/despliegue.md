# Pasos de despliegue inicial en el servidor
## Crea el secreto sin salto de línea y protege permisos:

```Bash
mkdir -p secrets conf init backups
printf '%s' 'SqlS3rv3r_Pr0d!2026' > secrets/mssql_sa_password.txt
chmod 600 secrets/mssql_sa_password.txt
```

Verificación: Ejecuta ls -la secrets/ y confirma que los permisos sean -rw-------.

## Levanta el contenedor:

``` Bash
docker compose -f sqlserver-prod.yml up -d
```
Verificación: Ejecuta docker compose -f sqlserver-prod.yml ps y espera a que muestre Up (healthy).

## Ejecuta el script de creación de BD y usuarios restringidos:

```Bash
docker exec -i sqlserver_prod /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$(cat secrets/mssql_sa_password.txt)" -C < ./init/01-security-users.sql
```

Verificación: Conéctate con el nuevo usuario restringido para validar acceso: docker exec -it sqlserver_prod /opt/mssql-tools18/bin/sqlcmd -S localhost -U app_backend_user -P "Clave_App_Prod_Fuerte#2026" -d AppProduccion -C -Q "SELECT USER_NAME()".