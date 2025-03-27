# Imagem base otimizada
FROM php:8.2-apache

# Definição do fuso horário
ENV TZ=America/Sao_Paulo

# Instala extensões essenciais
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    && docker-php-ext-install pdo pdo_mysql gd \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Ativa erro de logs para debug
RUN echo "error_log = /dev/stderr" > /usr/local/etc/php/conf.d/error-logging.ini

# Copia os arquivos do projeto para o container
COPY . /var/www/html/

# Define permissões para evitar problemas de acesso
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Exposição da porta do Apache
EXPOSE 80

# Inicializa o Apache
CMD ["apache2-foreground"]

