#!/bin/bash
set -e

cd /var/www/html

echo "Running Laravel startup commands..."

php artisan config:cache
php artisan route:cache
php artisan view:cache

# Uncomment if needed
# php artisan migrate --force
# php artisan storage:link
# php artisan queue:restart

echo "Starting Apache..."

exec "$@"