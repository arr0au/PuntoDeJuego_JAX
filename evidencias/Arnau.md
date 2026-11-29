# Evidencias Arnau

## PRACTICA 1: INICIAR WEB ESTÁTICA

<img width="286" height="218" alt="image" src="https://github.com/user-attachments/assets/af20836e-0868-477a-b9e7-95a8022cf0f3" />

## Instalació de HTTP SERVER: 

<img width="546" height="205" alt="image" src="https://github.com/user-attachments/assets/1fa99484-7261-4784-a232-9810b508dbc3" />

## PRACTICA 2: WEB DINAMICA

En esta práctica se adjuntó una estructura de carpetas de web dinamica en php/public/, al recargar la página, cambia la hora, demostrando que es cambiante por el paso del tiempo, no como la anterior.

<img width="303" height="361" alt="image" src="https://github.com/user-attachments/assets/ada80ae5-7e53-4021-b971-d911c93af12d" />

<img width="1917" height="992" alt="image" src="https://github.com/user-attachments/assets/2882ed6d-319b-4cc5-9744-b30c01fbd168" />

<img width="1917" height="992" alt="image" src="https://github.com/user-attachments/assets/6e94d5ef-7073-4649-aa74-7a803336e982" />

## PRACTICA 3: BASE DE DATOS
<img width="312" height="736" alt="image" src="https://github.com/user-attachments/assets/8739b4e1-bbf3-45b8-9f2c-f8c372e1bf55" />

En esta práctica se adhiere una base de datos de MySQL en la web dinámica. La imagen adjunta muestra tanto salida de consola tanto datos de la tabla "inscripcions" i estructura de esta base de datos. Antes de empezar, conectarse mediante (en este caso) una extensión de VSCode "MySQL", iniciar sesión con un usuario aceptado por esta base de datos con todos los permisos. 
En la base de datos, primero se hacen los create table para poder agregar datos, después los insert de datos y si corresponde select's para ver la información.

<img width="1857" height="926" alt="image" src="https://github.com/user-attachments/assets/2c874250-20ee-428e-bc3f-ef0f6430f2ec" />

<img width="445" height="372" alt="image" src="https://github.com/user-attachments/assets/5f786470-a4e7-4cec-9f92-87e539688627" />

## PRACTICA 4: APLICACIÓN JAVA EN TOMCAT

En esta práctica se ha puesto en marcha la aplicación Java (`tornejos.war`) usando **Apache Tomcat 10.1** escuchando solo en local (`127.0.0.1:8080`), conectada a la misma base de datos MariaDB (`puntdejoc`) que usa PHP.

Para no guardar contraseñas dentro del proyecto ni en Git, los datos de conexión (`jdbcUrl`, `jdbcUser` y `jdbcPassword`) se han configurado fuera del `.war`, en el archivo de configuración de Tomcat (`conf/Catalina/localhost/tornejos.xml`), usando una cuenta (`java_user`) que solo tiene permiso para leer datos y modificar el resultado de las partidas.

### 1. Vista inicial en Java (`http://127.0.0.1:8080/tornejos/`)
Al abrir la web de Java se muestran los torneos activos y las **6 partidas repartidas en 3 rondas** de la *Liga de demostración*. La partida 3 (*Ronda 2 · Aina / Cris*) empieza como **Pendiente**:

![Vista inicial de torneos en Java](./img_arnau/java-tornejos-inicial.png)

### 2. Guardar un resultado desde Java
En la partida *Ronda 2 · Aina / Cris* se selecciona **Victoria del segundo** (`B`) y se pulsa **Guardar**. La aplicación guarda el cambio en MariaDB y muestra el mensaje de confirmación:

![Resultado guardado en Java](./img_arnau/java-tornejos-guardado.png)

### 3. Comprobación en el portal PHP
Al abrir la página de clasificación en PHP (`BD/public/index.php`), se ve que el cambio hecho desde Java se refleja al momento en la base de datos: **Cris** sube a **4 puntos** (1 victoria y 1 empate), seguido de **Aina** (3 puntos), **Dani** (1 punto) y **Biel** (0 puntos):

![Clasificación actualizada en PHP con Cris a 4 puntos](./img_arnau/php-ranking-cris-4.png)

Para arrancar todo junto, hay que encender el sistema de base de datos en este caso MariaDB, luego abrir el servidor php y finalmente ejecutar el script de catalina de Tomcat para utilizar la app de Java.

## PRACTICA 5: DESPLIEGUE EN CONTENEDORES (DOCKER)

En esta práctica se ha reproducido toda la aplicación de *Punto de Juego* usando contenedores Docker para que funcione igual en cualquier ordenador, sin mezclar datos con el sistema nativo.

### Versiones e instalación
- **Sistema:** Arch Linux (`Docker 29.10.0`, `Docker Compose 5.8.0`).
- **Administración:** Portainer CE (`portainer/portainer-ce:latest`) en `https://localhost:9443` con su propio volumen `portainer_data`.
- **Incidencia / decisión propia:**: Se copió la web estática personalizada del grupo a `Docker/estatica/` y se creó `Docker/.env` con contraseñas aleatorias, manteniendo `.env` fuera de Git.

### 1. Primer contenedor: web estática (`8081`)
Se levantó el contenedor `aea2-apache` (`httpd:2.4`) montando la carpeta `Docker/estatica/` en modo solo lectura en el puerto `127.0.0.1:8081`. Al entrar en `http://127.0.0.1:8081/` se ve la web estática del equipo:

![Web estática en contenedor Apache 8081](./img_arnau/docker-estatica-8081.png)

Después se detuvo y eliminó `aea2-apache` para dejar libre el puerto `8081` para Docker Compose.

### 2. Arquitectura con Docker Compose (4 servicios)
Con `compose.yaml` se levantaron 4 contenedores conectados a la red interna `aea2-contenedores_aplicacion`:
- **`web`** (`httpd:2.4`, puerto `127.0.0.1:8081`): recibe las peticiones del navegador y envía los `.php` a `php:9000` 
- **`php`** (`php:8.3-fpm` con `pdo_mysql`): ejecuta PHP y consulta MariaDB en `db:3306`.
- **`java`** (`tomcat:10.1-jdk17-temurin`, puerto `127.0.0.1:8082/tornejos/`): sirve el `.war` de torneos y se conecta a `db:3306` con las credenciales pasadas por variables de entorno.
- **`db`** (`mariadb:10.11`): guarda los datos en el volumen **`aea2-contenedores_dades`**,

### 3. Pruebas de colaboración, logs, persistencia y fallos
1. **Java → PHP:** Desde `http://127.0.0.1:8082/tornejos/` se registró **Victoria del segundo (`B`)** en la partida 3 (*Ronda 2 · Aina / Cris*):

![Resultado guardado desde Java en Docker 8082](./img_arnau/docker-java-guardado.png)

2. Al recargar `http://127.0.0.1:8081/`, el portal PHP mostró al instante la clasificación actualizada con **Cris a 4 puntos** (y `resultats.php` devolvió `403` porque la escritura está desactivada en PHP):

![Clasificación PHP en Docker 8081 con Cris a 4 puntos](./img_arnau/docker-php-ranking-cris-4.png)

3. **Logs de Apache (`web`):** Al visitar el portal se registraron las peticiones en los logs, por ejemplo `"GET / HTTP/1.1" 200` (página cargada bien) y `"GET /resultats.php HTTP/1.1" 403` (acceso bloqueado).
4. **Persistencia (`down` y `up -d`):** Se ejecutó `docker compose down` (borra contenedores y red, pero **NO** el volumen `dades`) y después `docker compose up -d`. Al volver a entrar en `http://127.0.0.1:8081/`, Cris seguía con **4 puntos**.
5. **Caída y recuperación de `db`:** Al parar solo la base de datos (`docker compose stop db`), PHP devolvió `503 Service Unavailable`. Al volver a arrancarla (`docker compose start db`), la web volvió a responder.


