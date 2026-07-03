FROM nginx:alpine
# Primero copiamos tu index.html
COPY index.html /usr/share/nginx/html/index.html
# Si el archivo por defecto de nginx sigue ahí, este comando lo reemplazará o eliminará
