Etapa 1 y 2 (Apache + PHP-FPM): en Arch la raíz es /srv/http 
(no /var/www/html), 
no existen a2enmod/a2enconf/apache2ctl (se edita /etc/httpd/conf/httpd.conf y se valida con apachectl configtest), 
y el socket está en /run/php-fpm/php-fpm.sock.

Etapa 3 (MariaDB + PHP): mariadb requiere inicialización previa con mariadb-install-db en instalaciones nuevas;
 no existe php-mysql como paquete aparte (extension=pdo_mysql se activa en /etc/php/php.ini, ya activa en este equipo), y el pool FPM está en /etc/php/php-fpm.d/www.conf.

Etapa 4 (Tomcat 10 + Java): el grupo de permisos para tornejos.xml es tomcat10 (no tomcat), y en este equipo el JDK por defecto actual es java-27-openjdk, por lo que conviene instalar jdk21-openjdk (o jdk17-openjdk) y fijarlo con archlinux-java.

Etapa 5 (Docker Compose): intalacionDockerCompose.sh es específico de Ubuntu; en Arch se instala con pacman -S docker docker-compose (ya instalados y con docker activo en este equipo). 

Además, 127.0.0.1:8081 y 127.0.0.1:8082 están actualmente en escucha en la máquina, por lo que habría conflicto de puertos al levantar contenedores/compose.yaml sin detener el stack previo.

Por lo que respecta el funcionamiento, y junto a la guía, se puede lanzar sin problemas(nos permite interactuar con todo, no presenta fallos y tiene su compatibilidad).
