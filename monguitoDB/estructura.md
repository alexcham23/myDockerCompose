## Estructura para desarrollo

```
mongo-local/
├── .env
├── .gitignore
├── mongo.yml
└── init/
    └── 01-init-user.js   # Crea usuario con permisos solo en tu BD (ejecutado 1 sola vez)
```
### URI de conexión para Mongoose en local:

```Plaintext
mongodb://mongoose_user:Mongoose_Local2026!@127.0.0.1:27017/mi_app_db?authSource=mi_app_db
```
(Nota el parámetro authSource=mi_app_db: es obligatorio cuando conectas con un usuario creado dentro de una base de datos específica en lugar de admin).

## Estructura de produccion

``` 
mongo-prod/
├── .env
├── .gitignore
├── mongo-prod.yml
├── secrets/
│   ├── mongo_root_password.txt   # chmod 600, sin salto de línea
│   └── mongo_app_password.txt    # chmod 600, sin salto de línea
├── conf/
│   └── mongod.conf               # Límites de caché WiredTiger y seguridad
└── init/
    └── 01-init-user.js           # Lee el secreto desde /run/secrets/
```



## Buenas prácticas del lado de Mongoose (Node.js / TypeScript)
Para que tu aplicación aproveche correctamente esta configuración en Docker:

URI de conexión en producción (usando el nombre del servicio mongodb):

```Plaintext
mongodb://mongoose_prod_user:TU_CLAVE@mongodb:27017/app_produccion?authSource=app_produccion
```

### Desactiva autoIndex en producción: 
En desarrollo, Mongoose crea índices automáticamente al arrancar, pero en producción esto puede bloquear colecciones grandes. Configúralo en tu conexión:

```JavaScript
await mongoose.connect(mongoUri, {
  autoIndex: process.env.NODE_ENV !== 'production',
  maxPoolSize: 20,              // Evita saturar conexiones concurrentes
  serverSelectionTimeoutMS: 5000 // Falla rápido si el contenedor no responde
});
```
### Backups y restauración con mongodump / mongorestore:

#### Crear respaldo comprimido:

```Bash
docker exec mongo_prod mongodump --username admin_root --password "$(cat secrets/mongo_root_password.txt)" --authenticationDatabase admin --db app_produccion --archive --gzip > backup_mongo.gz
Restaurar respaldo:
```

```Bash
docker exec -i mongo_prod mongorestore --username admin_root --password "$(cat secrets/mongo_root_password.txt)" --authenticationDatabase admin --archive --gzip < backup_mongo.gz
```