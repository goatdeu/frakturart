# Static hosting for FRAKTURART (e.g. Coolify, any Docker host)
FROM nginx:1.27-alpine
COPY dist/index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
