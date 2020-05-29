#!/bin/bash

service nginx  start #nginx -g 'daemon off;'
echo "launched nginx"
service php7.3-fpm start
echo "launched php7.3"
service mysql start

## Creating DB

mariadb -e "CREATE DATABASE wordpress DEFAULT CHARACTER SET utf8 COLLATE utf8_unicode_ci;"
mariadb -e "GRANT ALL ON wordpress.* TO 'wordpress_user'@'localhost' IDENTIFIED BY 'password';"
mariadb -e "FLUSH PRIVILEGES;"

## Conf Wordpress

mkdir /var/www/html/wordpress
cd /tmp
wget https://wordpress.org/latest.tar.gz
tar xzvf latest.tar.gz
rm /tmp/wordpress/wp-config-sample.php
cp -a /tmp/wordpress/. /var/www/html/wordpress
chown -R www-data:www-data /var/www/html/wordpress

## Conf phpMyAdmin --> check this tomorrow
mkdir /var/www/html/phpmyadmin
cd /tmp
wget https://files.phpmyadmin.net/phpMyAdmin/4.9.5/phpMyAdmin-4.9.5-all-languages.tar.gz 
mv phpMyAdmin-4.9.5-all-languages/ /usr/share/phpmyadmin
mkdir -p /var/lib/phpmyadmin/tmp
chown -R www-data:www-data /var/lib/phpmyadmin
cp /usr/share/phpmyadmin/config.sample.inc.php /usr/share/phpmyadmin/config.inc.php

## to keep container running

tail -f /dev/null
