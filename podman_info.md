## Solución A: Si quieres seguir usando Podman (lo que ya tienes instalado)

Solo necesitas habilitar el socket de Podman para tu usuario y especificar tu archivo con -f:

### Activa el socket de Podman para tu usuario:

```Bash
systemctl --user enable --now podman.socket
``` 

Verificación: Ejecuta systemctl --user status podman.socket y confirma que diga active (listening).

### Levanta tu contenedor especificando el archivo mysql.yml:

```Bash
docker compose -f mysql.yml up -d
```

Verificación: Ejecuta docker compose -f mysql.yml ps y verifica que el servicio mysql aparezca en estado Up o healthy.

(Opcional) Para quitar los dos mensajes informativos de Podman cada vez que ejecutas un comando:

```Bash
sudo touch /etc/containers/nodocker
```

### Solución B: Si prefieres usar Docker Engine oficial (en lugar de Podman)

Si instalaste podman-docker por accidente y quieres usar Docker real en Ubuntu:

Verifica si el servicio de Docker está instalado y detenido:

```Bash
sudo systemctl status docker
```
Si existe pero está inactivo, inícialo:

```Bash
sudo systemctl enable --now docker
``` 
(Si *podman-docker* sigue interceptando el comando *docker*, tendrías que desinstalarlo con *sudo apt remove podman-docker* e instalar *docker-ce* y *docker-compose-plugin*).


## Ingresar al contendor por medio de bash

```Bash
docker exec -it mysql_local bash
```

### Comandos útiles una vez adentro:
Conectarte directamente a la consola de MySQL:

```Bash
mysql -u root -p
```

(Escribe tu contraseña de root cuando te la pida; el cursor no mostrará caracteres mientras escribes).
Verificación: Verás el prompt mysql>.

Si quieres entrar directo a MySQL en un solo paso (sin pasar por bash):

```Bash
docker exec -it mysql_local mysql -u root -p
```

Para salir:
Escribe *exit* (una vez para salir de mysql> y otra vez para salir de bash y volver a tu PC).
