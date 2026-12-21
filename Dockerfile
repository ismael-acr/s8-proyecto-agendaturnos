# Imagen base oficial y liviana de Nginx sobre Alpine Linux
FROM nginx:alpine

# Copia los archivos estaticos del portal AgendaTurnos al directorio publico de Nginx
COPY src/ /usr/share/nginx/html/

# Documenta el puerto interno de escucha del servidor web
EXPOSE 80
