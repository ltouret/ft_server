# Use the official image as a parent image.
FROM debian 

# Set the working directory.
WORKDIR /var/www/html

RUN apt-get update \
	&& apt-get -y install wget \
	&& apt-get -y install nginx \ 
	&& apt-get -y install default-mysql-server default-mysql-client \
	&& apt-get -y install php-fpm php-mysql \
	&& apt-get -y install php-mbstring php-zip php-gd \ 
	&& apt-get -y install htop
	#&& apt-get -y install wordpress

COPY srcs/default /etc/nginx/sites-available/
COPY srcs/wp-config.php /var/www/html/wordpress/ 

ADD srcs/start.sh /
RUN chmod +x /start.sh

CMD ["/start.sh"]

#ENV MYSQL_ROOT_PASSWORD=test
#ENV MYSQL_ALLOW_EMPTY_PASSWORD=yes
#ENV MYSQL_DATABASE=wordpress
#ENV MYSQL_USER=waton
#ENV MYSQL_PASSWORD=password

