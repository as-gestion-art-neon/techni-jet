FROM nginx:alpine

# Copie la config nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copie le site (HTML + images)
COPY html/ /usr/share/nginx/html/

EXPOSE 80
