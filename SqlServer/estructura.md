## estructura de carpeta desarrollo
```
sqlserver-local/
├── .env                  # Variables locales (contraseña SA, puerto, versión)
├── .gitignore            # Ignora .env y archivos .bak pesados
├── sqlserver.yml         # Definición del servicio Docker Compose
├── conf/
│   └── mssql.conf        # (Opcional) Límites de memoria internos o agente SQL
├── init/
│   └── init.sql          # (Opcional) Script para crear BD y usuarios de app
└── backups/              # Carpeta local para colocar tus archivos .bak
``` 
## estrutura de carpeta para developer

```
sqlserver-prod/
├── .env                         # Configuración no sensible (versión, edición, TZ)
├── .gitignore                   # Ignora secrets/, .env y backups/
├── sqlserver-prod.yml           # Orquestación de producción (sin puertos expuestos)
├── secrets/
│   └── mssql_sa_password.txt    # Contraseña SA sin salto de línea (chmod 600)
├── conf/
│   └── mssql.conf               # Configuración interna del motor (solo lectura)
├── init/
│   └── 01-security-users.sql    # Creación de BDs, Logins y Users con privilegios mínimos
└── backups/                     # Carpeta montada para respaldos programados (cron)

```