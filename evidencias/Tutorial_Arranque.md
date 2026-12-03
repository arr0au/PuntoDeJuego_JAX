# 🚀 Tutorial: Cómo arrancar cada parte de Punto de Juego

Esta guía explica **paso a paso y sin rodeos** cómo poner en marcha cada etapa del proyecto (`./PuntDeJocJAX`), qué necesitas tener encendido en cada caso y en qué dirección web verlo.

---

## 🗺️ Mapa rápido: ¿Qué quieres arrancar hoy?

Antes de tocar la terminal, mira esta tabla para ir directo a lo que buscas:

| Parte del proyecto | Carpeta | ¿Qué hace? | ¿Dónde se abre? | ¿Necesita Base de Datos? |
| :--- | :--- | :--- | :--- | :---: |
| **1. Web Estática** | `./PuntDeJocJAX` | Portal HTML y CSS básico | `http://127.0.0.1:8000` | ❌ No |
| **2. Web PHP (sin BD)** | `./PuntDeJocJAX/php/` | Actividades dinámicas y hora en vivo | `http://127.0.0.1:8090` *(o Apache `80`)* | ❌ No |
| **3. Portal PHP + BD** | `./PuntDeJocJAX/BD/` | Clasificación real leída de MariaDB | `http://127.0.0.1:8091` *(o Apache `80`)* | ✅ Sí (MariaDB) |
| **4. API + Web Node.js** | `./PuntDeJocJAX/BD/api-js/` | API JSON (`/api/actividades`) + cliente JS | `http://127.0.0.1:3000` | ✅ Sí (MariaDB) |
| **5. App Java (Tomcat)** | `./PuntDeJocJAX/Java/` | Panel para cambiar resultados de partidas | `http://127.0.0.1:8080/tornejos/` | ✅ Sí (MariaDB) |
| **6. Todo en Docker ⭐** | `./PuntDeJocJAX/Docker/` | Levanta Apache + PHP + MariaDB + Java de golpe | PHP: `127.0.0.1:8081`<br>Java: `127.0.0.1:8082/tornejos/` | ✅ Incluida sola |

> 💡 **Consejo rápido:** Si solo quieres ver **todo el proyecto funcionando junto** sin instalar ni configurar servidores en tu sistema, salta directamente al **[Paso 6: Arrancar todo con Docker](#-6-modo-todo-en-uno-con-docker-el-más-fácil)**.

---

## 🧱 1. Web Estática (Etapa 1)

Es la primera versión del portal (`index.html`, `activitats.html`, `torneig.html`). No usa base de datos ni código de servidor.

### Cómo arrancarla en 10 segundos
1. Abre una terminal en la **raíz del proyecto** (`./PuntDeJocJAX`):
   ```bash
   cd ./PuntDeJocJAX
   ```
2. Lanza un servidor HTTP ligero con Python:
   ```bash
   python3 -m http.server 8000 --bind 127.0.0.1
   ```
3. Abre en tu navegador: 👉 **`http://127.0.0.1:8000`**
4. Para apagarlo, vuelve a la terminal y pulsa **`Ctrl + C`**.

*(Si prefieres servirla con Apache nativo, basta con copiar los `.html` y `style.css` a `/var/www/html/` y arrancar `sudo systemctl start apache2`, entrando en `http://127.0.0.1/`).*

---

## 🐘 2. Web Dinámica con PHP sin Base de Datos (Etapa 2)

Está en la carpeta `php/`. Genera la lista de actividades desde un array de PHP y muestra la **hora exacta del servidor** (cambia cada vez que recargas con `F5`).

### Opción A: Prueba rápida desde terminal (para ver que funciona)
```bash
cd ./PuntDeJocJAX/php
php -S 127.0.0.1:8090 -t public
```
👉 Abre **`http://127.0.0.1:8090`**. Recarga la página y verás cómo cambia el reloj. *(Apágalo con `Ctrl + C`)*.

### Opción B: Con Apache + PHP-FPM (despliegue oficial del encargo)
1. Asegúrate de tener activos **Apache** y **PHP-FPM**:
   ```bash
   sudo systemctl start apache2 php*-fpm
   ```
2. Copia solo el contenido de `php/public/` a la carpeta pública de Apache (por ejemplo `/var/www/html/php/`):
   ```bash
   sudo mkdir -p /var/www/html/php
   sudo cp -r ./PuntDeJocJAX/php/public/* /var/www/html/php/
   ```
3. Abre **`http://127.0.0.1/php/`**.

---

## 🗄️ 3. Base de Datos MariaDB + Portal PHP con Clasificación (Etapa 3)

Está en la carpeta `BD/`. Aquí la web deja de tener datos fijos y pasa a calcular la clasificación del torneo leyendo las partidas reales desde **MariaDB** (`puntdejoc`).

### Paso 3.1: Preparar y encender MariaDB (solo la primera vez)
1. Enciende el servicio de base de datos:
   ```bash
   sudo systemctl start mariadb
   ```
2. Entra como administrador a MariaDB desde la carpeta `BD/`:
   ```bash
   cd ./PuntDeJocJAX/BD
   sudo mariadb
   ```
3. Dentro de la consola de MariaDB, crea la base de datos y carga el esquema y los datos iniciales:
   ```sql
   CREATE DATABASE IF NOT EXISTS puntdejoc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   USE puntdejoc;
   SOURCE sql/01-esquema.sql;
   SOURCE sql/02-datos.sql;
   ```
4. Crea el usuario de solo lectura para PHP (cambia `1234` por la contraseña que quieras usar en local):
   ```sql
   CREATE USER IF NOT EXISTS 'portal_lectura'@'127.0.0.1' IDENTIFIED BY '1234';
   GRANT SELECT ON puntdejoc.* TO 'portal_lectura'@'127.0.0.1';
   FLUSH PRIVILEGES;
   EXIT;
   ```

### Paso 3.2: Arrancar la web PHP conectada a MariaDB

* **Modo rápido en terminal** (pasándole los datos de conexión al vuelo):
  ```bash
  cd ./PuntDeJocJAX/BD
  DB_HOST=127.0.0.1 DB_PORT=3306 DB_USER=portal_lectura DB_PASSWORD=1234 ALLOW_LAB_WRITE=0 php -S 127.0.0.1:8091 -t public
  ```
  👉 Abre **`http://127.0.0.1:8091`**. Verás el ranking calculado en vivo (*Aina 3 pts, Cris 1 pt, Dani 1 pt, Biel 0 pts*).

* **Modo Apache + PHP-FPM:** Publica `BD/public/` en Apache (manteniendo `BD/src/` un nivel por encima, fuera de la raíz pública) y define las variables `env[DB_HOST]`, `env[DB_PORT]`, `env[DB_USER]` y `env[DB_PASSWORD]` en la configuración del pool de `php-fpm`, reiniciando después `php-fpm`.

---

## 🟢 4. API REST y Cliente en Node.js (Ampliación `BD/api-js`)

Una alternativa moderna al portal PHP: un servidor **Node.js** que consulta la misma base de datos MariaDB, devuelve datos en formato **JSON** y los pinta en el navegador usando `fetch()`.

### Requisitos previos
* Tener **MariaDB encendida** (con la base `puntdejoc` del paso 3).
* Tener **Node.js 22 o superior** (`node -v`).

### Cómo arrancarlo paso a paso
1. Entra en la carpeta de la API e instala su conector de MariaDB:
   ```bash
   cd ./PuntDeJocJAX/BD/api-js
   npm ci
   ```
2. Crea tu archivo `.env` a partir de la plantilla:
   ```bash
   cp .env.example .env
   ```
3. Edita `.env` para que tenga tu usuario de lectura y tu contraseña de MariaDB:
   ```env
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_USER=portal_lectura
   DB_PASSWORD=1234
   PORT=3000
   ```
4. ¡Arráncalo!
   ```bash
   npm start
   ```
5. Prueba las dos direcciones en el navegador:
   * 🖥️ **Web cliente:** **`http://127.0.0.1:3000/`**
   * 📦 **JSON puro de la API:** **`http://127.0.0.1:3000/api/actividades`**

*(Truco: puedes lanzar los tests automáticos sin necesitar base de datos ejecutando `npm test`).*

---

## ☕ 5. Aplicación Java de Torneos en Tomcat (Etapa 4)

Está en `Java/tornejos.war`. Mientras que PHP **lee** la clasificación, esta app en Java sirve para **editar y guardar resultados de las partidas** en MariaDB.

### Requisitos previos
* **MariaDB encendida** (`sudo systemctl start mariadb`).
* **Java 17 o 21** y **Apache Tomcat 10.1** instalados.

### Cómo configurarla y arrancarla
1. **Crea el usuario de BD para Java** en MariaDB (con permiso para leer todo y actualizar solo la columna `resultat` de `partides`):
   ```sql
   CREATE USER IF NOT EXISTS 'portal_java'@'127.0.0.1' IDENTIFIED BY '1234';
   GRANT SELECT ON puntdejoc.* TO 'portal_java'@'127.0.0.1';
   GRANT UPDATE (resultat) ON puntdejoc.partides TO 'portal_java'@'127.0.0.1';
   FLUSH PRIVILEGES;
   ```
2. **Configura las credenciales en Tomcat** (fuera del `.war`). Crea el archivo `/etc/tomcat10/Catalina/localhost/tornejos.xml` (o en `conf/Catalina/localhost/tornejos.xml` de tu instalación de Tomcat):
   ```xml
   <Context>
     <Environment name="jdbcUrl" value="jdbc:mariadb://127.0.0.1:3306/puntdejoc" type="java.lang.String" override="false"/>
     <Environment name="jdbcUser" value="portal_java" type="java.lang.String" override="false"/>
     <Environment name="jdbcPassword" value="1234" type="java.lang.String" override="false"/>
   </Context>
   ```
3. **Despliega el `.war` y enciende Tomcat:**
   ```bash
   sudo cp ./PuntDeJocJAX/Java/tornejos.war /var/lib/tomcat10/webapps/
   sudo systemctl restart tomcat10
   ```
4. Abre en el navegador (⚠️ **usa `127.0.0.1`, no `localhost`, e incluye `/tornejos/`**):
   👉 **`http://127.0.0.1:8080/tornejos/`**

> 🎯 **La prueba estrella:** Cambia el resultado de una partida en Java (`http://127.0.0.1:8080/tornejos/`), pulsa **Guardar**, y recarga el portal PHP del Paso 3. ¡Verás cómo cambian los puntos al instante!

---

## 🐳 6. Modo "Todo en Uno" con Docker (El más fácil)

Está en la carpeta `Docker/`. Es la joya del proyecto: levanta automáticamente **4 contenedores conectados entre sí** (`web` Apache, `php` PHP-FPM, `db` MariaDB y `java` Tomcat) con la base de datos ya rellena y sin tocar nada de tu ordenador.

```
Navegador ──► 127.0.0.1:8081 ──► [web: Apache] ──► [php: PHP-FPM] ──┐
                                                                    ▼
Navegador ──► 127.0.0.1:8082/tornejos/ ──────────► [java: Tomcat] ─► [db: MariaDB]
```

### Paso 6.1: Preparar las contraseñas (solo la primera vez)
1. Entra en la carpeta `Docker`:
   ```bash
   cd ./PuntDeJocJAX/Docker
   ```
2. Crea el archivo `.env` a partir del ejemplo:
   ```bash
   cp .env.example .env
   chmod 600 .env
   ```
3. Genera 3 contraseñas seguras ejecutando `openssl rand -hex 16` tres veces y pégalas en `.env`:
   ```bash
   # Puedes rellenarlo automáticamente con este comando:
   cat <<EOF > .env
   DB_ROOT_PASSWORD=$(openssl rand -hex 16)
   PHP_DB_PASSWORD=$(openssl rand -hex 16)
   JAVA_DB_PASSWORD=$(openssl rand -hex 16)
   EOF
   ```
   > ⚠️ **Muy importante:** `JAVA_DB_PASSWORD` **debe tener al menos 16 caracteres y solo letras y números** (sin guiones ni símbolos raros). Usar `openssl rand -hex 16` garantiza que funcione a la primera.

### Paso 6.2: ¡Encender todo el ecosistema!
Ejecuta desde `Docker/`:
```bash
sudo docker compose up --build -d
```
Comprueba que los 4 servicios estén en marcha y que `db` ponga `(healthy)`:
```bash
sudo docker compose ps
```

### Paso 6.3: Entrar a las aplicaciones
* 🏆 **Portal PHP (Clasificación):** 👉 **`http://127.0.0.1:8081/`**
* ♟️ **Panel Java (Editar partidas):** 👉 **`http://127.0.0.1:8082/tornejos/`**

Prueba a cambiar la *Partida 3 (Aina / Cris)* a **Victoria del segundo (B)** en Java (`8082`) y recarga PHP (`8081`): verás a **Cris subir a 4 puntos**.

### Paso 6.4: Cómo apagar o reiniciar Docker
* **Apagar guardando tus cambios de partidas:**
  ```bash
  sudo docker compose down
  ```
  *(Cuando quieras volver otro día, solo haz `sudo docker compose up -d` y todo seguirá como lo dejaste).*
* **Ver qué está pasando si algo falla (logs):**
  ```bash
  sudo docker compose logs -f
  ```
* **Borrar TODO y volver a los datos de fábrica:**
  ```bash
  sudo docker compose down -v
  ```
  *(⚠️ El `-v` borra el volumen `dades` de la base de datos).*

*(Nota: Si también quieres probar en Docker únicamente la **web estática** suelta como en la primera parte de la práctica 5, apaga antes Compose con `sudo docker compose down` para liberar el puerto `8081` y lanza: `sudo docker run -d --name aea2-apache -p 127.0.0.1:8081:80 --mount type=bind,source="$(pwd)/estatica",target=/usr/local/apache2/htdocs,readonly httpd:2.4`. Acuérdate de hacer `sudo docker rm -f aea2-apache` cuando termines).*

---

## 🛠️ Solución rápida de problemas típicos (SOS)

* ❌ **Error `Bind for 127.0.0.1:8081 failed: port is already allocated` en Docker**
  Tienes el contenedor de prueba `aea2-apache` (u otro proceso) ocupando el puerto `8081`. Bórralo con:
  ```bash
  sudo docker rm -f aea2-apache
  ```
* ❌ **Me sale `404 Not Found` al entrar al puerto de Java (`8080` o `8082`)**
  La raíz de Tomcat está vacía a propósito. Asegúrate de añadir **`/tornejos/`** al final de la URL: `http://127.0.0.1:8082/tornejos/`.
* ❌ **Me sale `403 Forbidden` en la app de Java o en `resultats.php`**
  * En **Java**: entra usando **`127.0.0.1`**, nunca desde otra IP de la red (por seguridad solo acepta tráfico local).
  * En **`resultats.php`**: ¡es normal! Está bloqueado a propósito (`ALLOW_LAB_WRITE=0`), ya que los resultados se editan desde Java.
* ❌ **Me sale `503 Service Unavailable` en PHP, Node.js o Java**
  Significa que la web funciona, pero **no puede hablar con MariaDB**. Revisa que MariaDB esté encendida (`sudo systemctl status mariadb` o `sudo docker compose ps`) y que el usuario/contraseña coincidan con tu `.env` o `tornejos.xml`.
* ❌ **El contenedor `db` de Docker falla al iniciar por primera vez**
  Casi seguro que `JAVA_DB_PASSWORD` en `Docker/.env` tiene menos de 16 caracteres o tiene algún símbolo especial. Haz `sudo docker compose down -v`, regenera el `.env` con `openssl rand -hex 16` y vuelve a hacer `sudo docker compose up --build -d`.
