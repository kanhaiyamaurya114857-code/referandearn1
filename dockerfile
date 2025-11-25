FROM php:8.1-apache

# Enable mod_rewrite for .htaccess
RUN a2enmod rewrite

# Install necessary packages
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    && docker-php-ext-install pdo pdo_mysql

# Copy application files
COPY . /var/www/html/

# Set proper permissions
RUN chown -R www-data:www-data /var/www/html/ \
    && chmod 755 /var/www/html/ \
    && chmod 664 /var/www/html/users.json \
    && chmod 664 /var/www/html/error.log

# Create these files if they don't exist
RUN touch /var/www/html/users.json /var/www/html/error.log \
    && chown www-data:www-data /var/www/html/users.json /var/www/html/error.log

EXPOSE 80