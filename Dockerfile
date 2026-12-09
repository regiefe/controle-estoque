FROM php:8.2-cli

# Instala extensões necessárias
RUN apt-get update && apt-get install -y unzip zip git sqlite3

# Cria diretório da aplicação
WORKDIR /app

# Copia arquivos para dentro do container
COPY . /app

# Cria e popula o banco de dados ao construir a imagem
RUN sqlite3 modelo/database/loja.db < modelo/database/loja.sql

# Comando padrão do container
CMD ["php", "-S", "0.0.0.0:8042", "-t", "."]

