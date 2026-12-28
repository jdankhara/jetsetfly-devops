FROM php:8.2-apache
RUN docker-php-ext-install mysqli pdo_mysql
COPY . /var/www/html/
RUN printf 'output_buffering=On\ndisplay_errors=Off\nlog_errors=On\n' > /usr/local/etc/php/conf.d/app.ini
