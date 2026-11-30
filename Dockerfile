FROM dunglas/frankenphp:1-php8.3-alpine

# Install ekstensi PHP dan Node.js untuk build asset Vite
RUN install-php-extensions pdo_mysql mbstring exif pcntl bcmath gd intl zip opcache \
    && apk add --no-cache nodejs npm

WORKDIR /app

# Salin composer dan install dependency production
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY composer.json composer.lock ./
RUN composer install --no-dev --optimize-autoloader --no-scripts

# Salin seluruh kode aplikasi
COPY . .

# Build asset frontend (Tailwind / Vite)
RUN npm ci && npm run build && rm -rf node_modules

# Siapkan folder writable di /tmp saat runtime & jalankan FrankenPHP
RUN mkdir -p /tmp/storage/framework/views \
    /tmp/storage/framework/cache \
    /tmp/storage/framework/sessions \
    /tmp/storage/logs \
    /tmp/bootstrap/cache \
    && chmod -R 777 /tmp/storage /tmp/bootstrap

EXPOSE 8080

CMD ["sh", "-c", "mkdir -p /tmp/storage/framework/views /tmp/storage/framework/cache /tmp/storage/framework/sessions /tmp/storage/logs /tmp/bootstrap/cache && php artisan config:cache && php artisan route:cache && frankenphp php-server --listen :8080 --root public/"]
