# Usar NGINX ligero
FROM nginx:alpine

# Eliminar configuración default
RUN rm -rf /usr/share/nginx/html/*

# Copiar tu proyecto (index.html)
COPY . /usr/share/nginx/html

# Exponer puerto (Render usa 10000 internamente pero NGINX usa 80)
EXPOSE 80

# Ejecutar nginx
CMD ["nginx", "-g", "daemon off;"]