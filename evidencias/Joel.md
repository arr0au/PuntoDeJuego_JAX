# EVIDENCIAS DE JOEL

## ENCARGO 1: PAGINA ESTATICA

### INSTALAR APACHE 2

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

### EJECUTAR PHP

```bash
sudo apt install php-fpm

php -S localhost:8090
```



## ENCARGO 3: DATOS Y CLASIFICACION

### INSTALAR MARIA DB

```bash
sudo apt install mariadb-server

sudo mariadb-secure-installation

sudo systemctl start mariadb
sudo systemctl status mariadb

mariadb -u root -p
```

### BBDD

He descargado la extension de MySQL en VSCode

Despues se ha creado la bbdd en el mariadb

Se han introducido las tablas y valores

Y se ha creado la conexion a la bbdd desde la extension

<img width="1596" height="396" alt="image" src="https://github.com/user-attachments/assets/9f76ca22-4d3c-4555-87b8-0d424924f01f" />



<img width="1920" height="1008" alt="image" src="https://github.com/user-attachments/assets/43c4cda0-b6b0-427e-bc07-929ce3b5ae4a" />

## ENCARGO 4: APLICACION JAVA

### INSTALAR TOMCAT

```bash
sudo apt install -y openjdk-21-jdk

java -version

sudo useradd -m -U -d /opt/tomcat -s /bin/false tomcat
```

sudo apt install tomcat10 tomcat10-admin -y

dpkg -l | grep -i tomcat

#### CREAMOS UN USUARIO ESPECIFICO PARA TOMCAT

```sql
CREATE USER 'java_user' @'localhost' IDENTIFIED BY '1234';
GRANT ALL PRIVILEGES ON puntdejoc.* TO 'java_user' @'localhost';
FLUSH PRIVILEGES;
```

### INSTALAR DOCKER Y PORTAINER

Utilizado el sh
