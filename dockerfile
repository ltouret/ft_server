# Use the official image as a parent image.
FROM debian:buster 

# Set the working directory.
WORKDIR /var/www/html

# Installing necessary software
RUN apt-get update \
	&& apt-get -y install wget \
	&& apt-get -y install nginx \ 
	&& apt-get -y install default-mysql-server default-mysql-client \
	&& apt-get -y install php-fpm php-mysql \
	&& apt-get -y install php-mbstring php-zip php-gd

# Copying configuration files
COPY srcs/default /etc/nginx/sites-available/
COPY srcs/wp-config.php /var/www/html/wordpress/ 
COPY srcs/config.inc.php /var/www/html/phpmyadmin/

# Copy & run srcs/start.sh
COPY srcs/start.sh /
RUN chmod +x /start.sh
ENTRYPOINT ["/start.sh"]
