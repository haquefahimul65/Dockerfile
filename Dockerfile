# Use Alpine for minimal size
FROM alpine:latest

# Install nginx and tor
RUN apk add --no-cache nginx tor

# Copy your portfolio to nginx's default directory
COPY ./my-portfolio/ /var/www/html/

# Configure nginx (minimal)
RUN echo "server { listen 80; root /var/www/html; index index.html; }" > /etc/nginx/http.d/default.conf

# Expose Tor's control port (for .onion address) and nginx port
EXPOSE 9051 80

# Start Tor and nginx
CMD ["sh", "-c", "nginx && tor --quiet --allow-missing-torrc --ignore-missing-torrc --client-only 0 --socks-port 0 --control-port 9051 --http-port 80 --DataDirectory /tmp/tor"]
