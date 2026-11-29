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

![Vista inicial de torneos en Java](./img/java-tornejos-inicial.png)

### 2. Guardar un resultado desde Java
En la partida *Ronda 2 · Aina / Cris* se selecciona **Victoria del segundo** (`B`) y se pulsa **Guardar**. La aplicación guarda el cambio en MariaDB y muestra el mensaje de confirmación:

![Resultado guardado en Java](./img/java-tornejos-guardado.png)

### 3. Comprobación en el portal PHP
Al abrir la página de clasificación en PHP (`BD/public/index.php`), se ve que el cambio hecho desde Java se refleja al momento en la base de datos: **Cris** sube a **4 puntos** (1 victoria y 1 empate), seguido de **Aina** (3 puntos), **Dani** (1 punto) y **Biel** (0 puntos):

![Clasificación actualizada en PHP con Cris a 4 puntos](./img/php-ranking-cris-4.png)
