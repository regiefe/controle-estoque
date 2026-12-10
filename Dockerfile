FROM php:8.2-cli

# Instala extensões necessárias
RUN apt-get update && apt-get install -y unzip zip git sqlite3

# Instala o PHPUnit (phar) para rodar os testes dentro do container
RUN php -r "copy('https://phar.phpunit.de/phpunit-10.phar', '/usr/local/bin/phpunit');" \
    && chmod +x /usr/local/bin/phpunit

# Cria diretório da aplicação
WORKDIR /app

# Copia arquivos para dentro do container
COPY . /app

# Cria e popula o banco de dados ao construir a imagem
RUN sqlite3 modelo/database/loja.db < modelo/database/loja.sql

# Comando padrão do container
CMD ["php", "-S", "0.0.0.0:8042", "-t", "."]

