FROM nginx:latest

# Instala pacotes adicionais
RUN apt-get update && apt-get install -y \
    curl \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Copia o arquivo de configuração Nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Copia os arquivos do site
COPY ./html /usr/share/nginx/html/

# Expõe a porta 80
EXPOSE 80

# Comando para rodar o Nginx
CMD ["nginx", "-g", "daemon off;"]
