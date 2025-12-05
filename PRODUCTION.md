# Production Configuration Guide

## Production Branch Setup

This branch is configured for production deployment of Ybanagify.

## Initial Setup

1. **Copy environment file:**
   ```bash
   cp .env.production.example .env
   ```

2. **Configure environment variables:**
   - Set `APP_URL` to your production domain
   - Update database credentials
   - Configure mail settings
   - Set Redis credentials if using
   - Add other service credentials as needed

3. **Generate application key:**
   ```bash
   php artisan key:generate
   ```

4. **Install dependencies:**
   ```bash
   composer install --optimize-autoloader --no-dev
   npm ci --production
   ```

5. **Build assets:**
   ```bash
   npm run build
   ```

6. **Run migrations:**
   ```bash
   php artisan migrate --force
   ```

7. **Optimize for production:**
   ```bash
   php artisan config:cache
   php artisan route:cache
   php artisan view:cache
   ```

## Deployment

Use the automated deployment script:
```bash
chmod +x deploy.sh
./deploy.sh
```

## Production Checklist

- [ ] APP_ENV=production
- [ ] APP_DEBUG=false
- [ ] APP_KEY generated
- [ ] Database configured with production credentials
- [ ] SSL certificate installed
- [ ] File permissions set correctly (755 for storage, bootstrap/cache)
- [ ] Cron jobs configured for scheduled tasks
- [ ] Queue workers running (if using queues)
- [ ] Backup strategy implemented
- [ ] Monitoring and logging configured
- [ ] Security headers configured
- [ ] CORS settings reviewed
- [ ] Rate limiting configured

## Performance Optimization

- Use Redis for cache and sessions
- Enable OPcache in PHP
- Configure CDN for static assets
- Use queue workers for background jobs
- Enable HTTP/2 on web server
- Compress assets (gzip/brotli)

## Security

- Keep dependencies updated
- Regular security audits
- Configure firewall
- Use strong database passwords
- Enable CSRF protection
- Validate all inputs
- Use HTTPS only

## Maintenance

- Regular database backups
- Monitor error logs
- Update dependencies monthly
- Review and optimize slow queries
- Clean up old logs and cache

## Support

For issues or questions, contact the development team.
