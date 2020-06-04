#!/bin/bash

## Creating DB & users

service mysql start
mariadb -e "SET PASSWORD FOR 'root'@'localhost' = PASSWORD('toor');"
mariadb -e "CREATE DATABASE wordpress DEFAULT CHARACTER SET utf8 COLLATE utf8_unicode_ci;"
mariadb -e "GRANT ALL ON wordpress.* TO 'wordpress_user'@'localhost' IDENTIFIED BY 'password';"
mariadb -e "GRANT ALL PRIVILEGES ON phpmyadmin.* TO 'pma'@'localhost' IDENTIFIED BY 'pmapass';"
mariadb -e "FLUSH PRIVILEGES;"
service mysql restart

## Conf Wordpress

wget https://wordpress.org/latest.tar.gz
tar xzvf latest.tar.gz
rm /var/www/html/wordpress/wp-config-sample.php
chown -R www-data:www-data /var/www/html/wordpress
rm latest.tar.gz

## Conf phpMyAdmin

wget https://files.phpmyadmin.net/phpMyAdmin/4.9.5/phpMyAdmin-4.9.5-all-languages.tar.gz 
tar xzvf phpMyAdmin-4.9.5-all-languages.tar.gz
mv phpMyAdmin-4.9.5-all-languages/* /var/www/html/phpmyadmin/
rm phpmyadmin/config.sample.inc.php
chown -R www-data:www-data /var/www/html/phpmyadmin
rm -rf phpMyAdmin-4.9.5-all-languages.tar.gz phpMyAdmin-4.9.5-all-languages

## Conf ssl

openssl req -nodes -newkey rsa:2048 -keyout server.key -out server.csr -subj "/C=GB/ST=London/L=London/O=Global Security/OU=IT Department/CN=example.com"
openssl x509 -req -days 365 -in server.csr -signkey server.key -out server.crt
cp server.crt /etc/ssl/ssl.crt
cp server.key /etc/ssl/ssl.key
rm server.*

## Handle autoindex

mkdir /var/www/html/autoindex/
if [ "$1" == "off" ]; then
	sed -i '32d' /etc/nginx/sites-available/default
	echo "<h1>Autoindex off</h1>" > autoindex/index.html
	echo Autoindex is "$1"
else
	touch /var/www/html/autoindex/autoindex_on.txt
	echo Autoindex is on
fi

## Start services &  keep container running

service php7.3-fpm start
nginx -g 'daemon off;'
