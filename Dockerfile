FROM alpine:latest

RUN apk add --no-cache nginx tor

# Copy your static site
COPY ./my-portfolio/ /var/www/html/

# Configure nginx to run in foreground
RUN echo "daemon off;" >> /etc/nginx/nginx.conf && \
    echo "server { listen 80; root /var/www/html; index index.html; }" > /etc/nginx/http.d/default.conf

# Start nginx in foreground (tor is NOT needed for a static site!)
CMD ["nginx"]
