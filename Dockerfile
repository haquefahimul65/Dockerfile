FROM alpine:latest

RUN apk add --no-cache nginx

COPY ./my-portfolio/ /var/www/html/

# Ensure nginx stays in foreground
RUN sed -i 's/^http {/daemon off;\nhttp {/' /etc/nginx/nginx.conf || \
    echo "daemon off;" >> /etc/nginx/nginx.conf

EXPOSE 80
CMD ["nginx"]
