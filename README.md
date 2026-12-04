# myDockerCompose

<div align="center">

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Docker Compose](https://img.shields.io/badge/Docker%20Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Podman](https://img.shields.io/badge/Podman-892CA0?style=for-the-badge&logo=podman&logoColor=white)

![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white)
![MongoDB](https://img.shields.io/badge/MongoDB-47A248?style=for-the-badge&logo=mongodb&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Valkey (Redis)](https://img.shields.io/badge/Valkey%20(Redis)-DC382D?style=for-the-badge&logo=redis&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge)

</div>

Colección de configuraciones listas para usar con **Docker Compose** (y compatibles con **Podman**) para desplegar distintos motores de bases de datos y caché, separadas en entornos de **desarrollo (`dev`)** y **producción (`prod`)**.

---

## Motores incluidos

| Motor | Carpeta | Desarrollo (`dev`) | Producción (`prod`) | Puerto local por defecto | Guía detallada |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **MariaDB** | [`MariaDB/`](MariaDB/) | [`MariaDB/mariadb-dev/maria.yml`](MariaDB/mariadb-dev/maria.yml) | [`MariaDB/mariadb-prod/mariadb-prod.yml`](MariaDB/mariadb-prod/mariadb-prod.yml) | `3306` | [estructura.md](MariaDB/estructura.md) |
| **MongoDB** | [`monguitoDB/`](monguitoDB/) | [`monguitoDB/mongo_dev/mongo.yml`](monguitoDB/mongo_dev/mongo.yml) | [`monguitoDB/mongo_prod/mongo-prod.yml`](monguitoDB/mongo_prod/mongo-prod.yml) | `27017` | [estructura.md](monguitoDB/estructura.md) |
| **MySQL** | [`Mysql/`](Mysql/) | [`Mysql/mysql_dev/mysql.yml`](Mysql/mysql_dev/mysql.yml) | [`Mysql/mysql_prod/mysql_prod.yml`](Mysql/mysql_prod/mysql_prod.yml) | `3306` | [estructura.md](Mysql/estructura.md) |
| **PostgreSQL** | [`Postgress/`](Postgress/) | [`Postgress/postgress_dev/postgres.yml`](Postgress/postgress_dev/postgres.yml) | [`Postgress/postgress_prod/postgres_prod.yml`](Postgress/postgress_prod/postgres_prod.yml) | `5432` | [estructura.md](Postgress/estructura.md) |
| **Valkey (Redis)** | [`Redis/`](Redis/) | [`Redis/redis_dev/redis.yaml`](Redis/redis_dev/redis.yaml) | [`Redis/redis_prod/redis.yml`](Redis/redis_prod/redis.yml) | `6379` | [estructura.md](Redis/estructura.md) |
| **SQL Server** | [`SqlServer/`](SqlServer/) | [`SqlServer/sqlserver.yml`](SqlServer/sqlserver.yml) | [`SqlServer/produccion/sqlserver_prod.yml`](SqlServer/produccion/sqlserver_prod.yml) | `1433` | [estructura.md](SqlServer/estructura.md) · [despliegue.md](SqlServer/produccion/despliegue.md) |

> **Nota:** Las carpetas [`db_old/`](db_old/) y [`Mysql/mysql_old_preview/`](Mysql/mysql_old_preview/) conservan configuraciones anteriores de referencia.

---

## Arquitectura: Desarrollo vs. Producción

Cada motor sigue una separación clara entre ambos entornos:

### Desarrollo (`*_dev` / local)
- **Acceso local seguro:** Los puertos se enlazan únicamente a `127.0.0.1` para evitar exposición en la red local.
- **Red compartida:** La mayoría de servicios utilizan la red externa `dev_network` (excepto `SqlServer/sqlserver.yml`, que la crea localmente como `bridge`).
- **Variables de entorno:** Credenciales y versiones configuradas mediante archivos `.env`.
- **Healthchecks y límites de recursos:** Incluidos para validar disponibilidad y controlar CPU/memoria en tu equipo.

### Producción (`*_prod` / `produccion`)
- **Sin puertos expuestos:** Ningún contenedor publica puertos al host; la comunicación ocurre únicamente dentro de la red interna aislada `backend_internal` (`internal: true`).
- **Docker Secrets:** Las contraseñas se montan desde archivos en `secrets/` hacia `/run/secrets/` en lugar de pasarse como variables de entorno planas.
- **Endurecimiento (`hardening`):** Incluye `security_opt: [no-new-privileges:true]`, usuarios de aplicación con privilegios mínimos mediante scripts en `init/`, configuración personalizada en `conf/` o `conf.d/`, límites/reservas de recursos y rotación de logs (`json-file`).

---

## Requisitos previos

- **Docker Engine** con **Docker Compose v2**, o **Podman** con `podman-docker` y socket habilitado.
- Si utilizas **Podman**, consulta la guía de configuración en [`podman_info.md`](podman_info.md).

---

## Guía de inicio rápido

### 1. Entorno de desarrollo

1. Crea la red externa compartida (solo es necesario la primera vez):
   ```bash
   docker network create dev_network
   ```
   *(Omite este paso si ya existe o si vas a levantar únicamente `SqlServer/sqlserver.yml`.)*

2. Entra en la carpeta del servicio deseado (por ejemplo, PostgreSQL):
   ```bash
   cd Postgress/postgress_dev
   ```

3. Crea o revisa tu archivo `.env` tomando como base la plantilla `.env.example` de esa carpeta.

4. Levanta el contenedor en segundo plano:
   ```bash
   docker compose -f postgres.yml up -d
   ```

5. Verifica que el servicio esté saludable (`healthy`):
   ```bash
   docker compose -f postgres.yml ps
   ```

### 2. Entorno de producción

1. Entra en la carpeta de producción del motor correspondiente (por ejemplo, MariaDB):
   ```bash
   cd MariaDB/mariadb-prod
   ```

2. Configura el archivo `.env` con las variables no sensibles (versión, nombre de BD, usuario de aplicación, zona horaria).

3. Configura los archivos dentro de `secrets/` con las contraseñas reales:
   - Sin saltos de línea al final del archivo (por ejemplo, usando `printf '%s' 'TuClaveSegura' > secrets/archivo.txt`).
   - Con permisos restrictivos:
     ```bash
     chmod 600 secrets/*.txt
     ```

4. Si la carpeta `init/` contiene scripts `.sh`, asegúrate de que tengan permisos de ejecución:
   ```bash
   chmod +x init/*.sh
   ```

5. Levanta el servicio:
   ```bash
   docker compose -f mariadb-prod.yml up -d
   ```

---

## Comandos útiles

```bash
# Ver estado de los contenedores
docker compose -f <archivo.yml> ps

# Ver logs en tiempo real
docker compose -f <archivo.yml> logs -f

# Detener y eliminar contenedores (conserva los volúmenes de datos)
docker compose -f <archivo.yml> down

# Detener y eliminar contenedores junto con sus volúmenes (¡borra los datos!)
docker compose -f <archivo.yml> down -v
```

Para comandos específicos de consola interactiva, backups y restauración de cada motor, revisa el archivo `estructura.md` dentro de cada directorio.

---

## Seguridad

- El archivo [`.gitignore`](.gitignore) raíz ignora `.env`. Antes de publicar cambios en un repositorio remoto, asegúrate de **no versionar** archivos `.env` con credenciales reales ni el contenido de las carpetas `secrets/` con contraseñas de producción.
