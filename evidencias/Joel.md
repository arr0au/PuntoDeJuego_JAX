# EVIDENCIAS DE JOEL

Sistema Operativo: Zorin OS

## ENCARGO 1: PAGINA ESTATICA

<img width="218" height="142" alt="image" src="https://github.com/user-attachments/assets/eb13004c-daa7-4e79-bee7-23f6ac9e8443" />

### INSTALAR APACHE 2

En este primer encargo se ha instalado el servidor web Apache 2, comprobando que el servicio quede activo y habilitando el tráfico en el firewall ufw para poder servir la página web estática.

```bash
sudo apt install apache2

sudo systemctl status apache2

apache2.service - The Apache HTTP Server
    Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
    Active: active (running) since Mon 2026-10-26 16:28:49 CET; 29s ago

sudo ufw allow 'Apache'
Rule added
Rule added (v6)
```

<img width="1920" height="1008" alt="image" src="https://github.com/user-attachments/assets/627aff21-74f8-4e13-999e-7d3519b2dd07" />

## ENCARGO 2: PORTAL DINAMICO CON PHP

<img width="260" height="253" alt="image" src="https://github.com/user-attachments/assets/c1097162-2bf3-403f-b1a8-168f9e4c6506" />

### EJECUTAR PHP

Para añadir contenido dinámico, se ha instalado php-fpm y se ha levantado el servidor integrado en el puerto 8090, permitiendo que la web genere respuestas variables al recargar la página.

```bash
sudo apt install php-fpm

php -S localhost:8090
```

## ENCARGO 3: DATOS Y CLASIFICACION

<img width="297" height="452" alt="image" src="https://github.com/user-attachments/assets/9e10cf02-1fad-4915-9302-3212f803d4a3" />

### INSTALAR MARIA DB

En esta práctica se ha instalado y asegurado el gestor de bases de datos MariaDB, verificando que el servicio esté en ejecución para almacenar los datos del portal.

```bash
sudo apt install mariadb-server

sudo mariadb-secure-installation

sudo systemctl start mariadb
sudo systemctl status mariadb

mariadb -u root -p
```

### BBDD

Para gestionar la base de datos de forma visual, se ha configurado la extensión de MySQL en VSCode:

* Se ha creado la base de datos en MariaDB y establecido la conexión desde el editor.
* Se han ejecutado las sentencias para crear las tablas e insertar los registros iniciales, comprobando posteriormente los datos almacenados.

<img width="1596" height="396" alt="image" src="https://github.com/user-attachments/assets/9f76ca22-4d3c-4555-87b8-0d424924f01f" />

<img width="1920" height="1008" alt="image" src="https://github.com/user-attachments/assets/43c4cda0-b6b0-427e-bc07-929ce3b5ae4a" />

## ENCARGO 4: APLICACION JAVA

<img width="291" height="672" alt="image" src="https://github.com/user-attachments/assets/0cd90d01-509c-43a8-ba77-fbaa10a6a42b" />

### INSTALAR TOMCAT

Para desplegar la aplicación web en Java, se ha instalado OpenJDK 21 junto con Apache Tomcat 10 y se ha creado su usuario de sistema dedicado tomcat.

```bash
sudo apt install -y openjdk-21-jdk

java -version

sudo useradd -m -U -d /opt/tomcat -s /bin/false tomcat

sudo apt install tomcat10 tomcat10-admin -y

dpkg -l | grep -i tomcat
```

#### CREAMOS UN USUARIO ESPECIFICO PARA TOMCAT

Finalmente, se ha creado el usuario java_user en MariaDB con permisos sobre la base de datos puntdejoc para que la aplicación en Tomcat pueda leer y actualizar la información compartida con el portal PHP.

```sql
CREATE USER 'java_user' @'localhost' IDENTIFIED BY '1234';
GRANT ALL PRIVILEGES ON puntdejoc.* TO 'java_user' @'localhost';
FLUSH PRIVILEGES;
```

En esta imagen se puede ver como se abre la web

<img width="1914" height="681" alt="image" src="https://github.com/user-attachments/assets/f10d3e65-e115-4fb0-b6b5-808461b2fd2f" />

En esta imagen se puede ver como se ha modificado la clasificacion

<img width="1914" height="681" alt="image" src="https://github.com/user-attachments/assets/3dd5fe76-28d3-4aa9-ab7f-81aa2287bca4" />

En esta imagen se puede ver como se ha actualizado la tabla

<img width="1920" height="940" alt="image" src="https://github.com/user-attachments/assets/8174551b-7f21-4548-b832-64afef3cb46a" />

## ENCARGO 5: CONTENEDORES

<img width="288" height="307" alt="image" src="https://github.com/user-attachments/assets/3c31be59-6a66-4034-9e83-e85230493dba" />

### Instalación
- Docker, Compose y Portainer instalados con el sh de Alicia.
- Versiones: Docker 29.10.0 y Docker Compose 5.8.0.
- Portainer en https://localhost:9443.

### 1. Web estática (8081)
Se ha levantado un contenedor Apache (aea2-apache) con nuestra web estática en 127.0.0.1:8081. Funciona igual que la nativa, solo falla el enlace Activitats PHP porque aquí no hay PHP.

<img width="1920" height="940" alt="image" src="https://github.com/user-attachments/assets/2d3efd51-b808-441f-81c8-0c882635c69e">

### 2. Cuatro servicios con Compose
Con docker compose up se han levantado web (Apache, 8081), php, db (MariaDB) y java (Tomcat, 8082). Las contraseñas van en el archivo .env, que no se sube a Git. Los datos se guardan en el volumen aea2-contenedores_dades.

<img width="1920" height="940" alt="image" src="https://github.com/user-attachments/assets/86252c53-b6bf-4497-a52e-6073387d2f7a">

### 3. Pruebas
1. Java y PHP: al guardar un resultado en Java, la clasificación de PHP cambia porque usan la misma base de datos.

<img width="1920" height="940" alt="image" src="https://github.com/user-attachments/assets/78fcbd16-35b5-4861-917c-2aace204e46b">

2. Persistencia: después de docker compose down y up -d los datos siguen guardados.
3. Caída de la base de datos: al pararla la web da error 503 y al arrancarla vuelve a funcionar.

