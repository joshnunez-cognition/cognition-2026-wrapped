FROM nginx:alpine

RUN printf 'server {\n\
    listen 8080;\n\
    server_name _;\n\
    root /usr/share/nginx/html;\n\
    index index.html;\n\
    gzip on;\n\
    gzip_types text/html text/css application/javascript image/svg+xml;\n\
    location = /og-image.png {\n\
        add_header Cache-Control "public, max-age=86400";\n\
    }\n\
    location / {\n\
        try_files $uri $uri/ /index.html;\n\
    }\n\
}\n' > /etc/nginx/conf.d/default.conf

COPY index.html og-image.png /usr/share/nginx/html/
RUN chmod 644 /usr/share/nginx/html/index.html /usr/share/nginx/html/og-image.png

EXPOSE 8080
