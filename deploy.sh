#!/bin/bash

# Production Deployment Script for Ybanagify
# This script automates the deployment process

echo "🚀 Starting production deployment..."

# Check if we're on production branch
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "production" ]; then
    echo "⚠️  Warning: Not on production branch. Current branch: $CURRENT_BRANCH"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Pull latest changes
echo "📥 Pulling latest changes..."
git pull origin production

# Install/Update Composer dependencies (production optimized)
echo "📦 Installing Composer dependencies..."
composer install --optimize-autoloader --no-dev

# Install/Update NPM dependencies
echo "📦 Installing NPM dependencies..."
npm ci --production

# Build frontend assets
echo "🔨 Building frontend assets..."
npm run build

# Clear and cache configuration
echo "⚙️  Optimizing configuration..."
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Run database migrations (with confirmation)
read -p "Run database migrations? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗄️  Running migrations..."
    php artisan migrate --force
fi

# Clear application cache
echo "🧹 Clearing application cache..."
php artisan cache:clear

# Set proper permissions
echo "🔐 Setting file permissions..."
chmod -R 755 storage bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache

# Restart queue workers (if using queues)
echo "🔄 Restarting queue workers..."
php artisan queue:restart

echo "✅ Deployment complete!"
echo "📝 Don't forget to:"
echo "   - Update .env file with production credentials"
echo "   - Generate APP_KEY if not set: php artisan key:generate"
echo "   - Configure web server (Nginx/Apache)"
echo "   - Set up SSL certificate"
echo "   - Configure firewall rules"
