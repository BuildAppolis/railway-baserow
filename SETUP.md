# Railway Baserow Template Setup Guide

## Quick Start

### Option 1: One-Click Deploy (Recommended)
1. Click the "Deploy on Railway" button in the README
2. Configure your domain and any additional settings
3. Click "Deploy" and wait for completion

### Option 2: Manual Setup
1. Fork this repository to your GitHub account
2. In Railway, click "New Project" → "Deploy from GitHub repo"
3. Select your forked repository
4. Configure environment variables if needed
5. Deploy

## Local Development

For testing and development, you can run Baserow locally:

### Prerequisites
- Docker and Docker Compose
- 4GB+ RAM available
- 2GB+ disk space

### Quick Start

1. **Clone and Setup**
   ```bash
   git clone https://github.com/YOUR_USERNAME/railway-baserow-template.git
   cd railway-baserow-template
   ```

2. **Start Services**
   ```bash
   ./scripts/start.sh
   ```

3. **Access Baserow**
   Open http://localhost:8080 in your browser

### Manual Local Setup

1. **Copy Environment File**
   ```bash
   cp .env.example .env
   ```

2. **Generate Secure Passwords**
   ```bash
   # Generate secret key
   openssl rand -base64 64

   # Generate database password
   openssl rand -base64 32

   # Generate Redis password
   openssl rand -base64 32
   ```

3. **Update .env File**
   Replace the placeholder values with your generated secrets

4. **Start Docker Compose**
   ```bash
   docker-compose up -d
   ```

## Configuration Options

### Basic Configuration

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `BASEROW_PUBLIC_URL` | Yes | Railway Domain | Public URL for Baserow |
| `SECRET_KEY` | Yes | Auto-generated | Security secret key |

### Optional Configuration

#### Email Settings
```env
EMAIL_SMTP=True
EMAIL_SMTP_HOST=smtp.gmail.com
EMAIL_SMTP_PORT=587
EMAIL_SMTP_USER=your-email@gmail.com
EMAIL_SMTP_PASSWORD=your-app-password
EMAIL_SMTP_USE_TLS=True
```

#### External Storage
```env
AWS_ACCESS_KEY_ID=your-access-key
AWS_SECRET_ACCESS_KEY=your-secret-key
AWS_STORAGE_BUCKET_NAME=your-bucket
AWS_S3_REGION_NAME=us-east-1
```

#### Performance Tuning
```env
BASEROW_AMOUNT_OF_GUNICORN_WORKERS=3
BASEROW_AMOUNT_OF_WORKERS=2
BASEROW_RUN_MINIMAL=no
```

## Deployment Verification

### Health Checks
After deployment, verify that Baserow is running:

1. **Check Health Endpoint**
   ```bash
   curl https://your-domain.railway.app/api/_health/
   ```

2. **Check Web Interface**
   Open your domain in a web browser

3. **Verify Database Connection**
   Create a test table and add some data

### Monitoring

- **Railway Dashboard**: Monitor resource usage and logs
- **Baserow Admin**: Access admin panel at `/admin/`
- **API Health**: Check `/api/_health/` endpoint

## Troubleshooting

### Common Issues

1. **Container Won't Start**
   - Check Railway build logs
   - Verify Dockerfile syntax
   - Ensure resource limits are sufficient

2. **Database Connection Failed**
   - Verify DATABASE_URL format
   - Check PostgreSQL service status
   - Confirm network connectivity

3. **High Memory Usage**
   - Increase RAM allocation
   - Enable minimal mode: `BASEROW_RUN_MINIMAL=yes`
   - Reduce worker counts

4. **Slow Performance**
   - Increase CPU allocation
   - Optimize database queries
   - Enable Redis caching

### Debug Commands

```bash
# Check container logs
docker-compose logs -f baserow

# Check database connection
docker-compose exec baserow python /baserow/backend/src/baserow/manage.py dbshell

# Check Redis connection
docker-compose exec redis redis-cli ping

# Run database migrations
docker-compose exec baserow python /baserow/backend/src/baserow/manage.py migrate
```

## Migration from Self-Hosted

If you have an existing self-hosted Baserow instance:

1. **Export Your Data**
   - Use Baserow's export feature
   - Export as JSON or CSV files

2. **Backup Database**
   ```bash
   # From existing installation
   docker exec baserow python /baserow/backend/src/baserow/manage.py backup -f backup.tar.gz
   ```

3. **Import to Railway**
   - Restore database backup
   - Import exported files
   - Update DNS/domain settings

## Backup and Recovery

### Automated Backups
Railway automatically creates database snapshots. For additional safety:

### Manual Backups
```bash
# Export all data
curl -H "Authorization: Token YOUR_API_TOKEN" \
     https://your-domain.railway.app/api/database/export/ > export.json

# Backup files
rsync -av /baserow/data/ user-files-backup/
```

### Recovery
1. Restore from Railway database snapshot
2. Import exported data
3. Restore user files if using external storage

## Scaling Considerations

### When to Scale
- High concurrent user count
- Large datasets (>100k rows)
- Complex formulas and calculations
- Heavy API usage

### Scaling Options
1. **Vertical Scaling**: Increase CPU/RAM in Railway
2. **Database Scaling**: Use external managed database
3. **File Storage**: Use S3 or similar for file storage
4. **CDN**: Add CDN for static assets

## Security Best Practices

1. **Use Strong Secrets**: Generate random secrets for all variables
2. **Enable HTTPS**: Railway provides automatic SSL
3. **Regular Updates**: Keep template and dependencies updated
4. **Access Control**: Limit who can access your instance
5. **Monitor Logs**: Regularly review access and error logs
6. **Backup Regularly**: Automate backup processes

## Support and Resources

- **Official Documentation**: [baserow.io/docs](https://baserow.io/docs/)
- **Community Forum**: [community.baserow.io](https://community.baserow.io/)
- **GitHub Issues**: [github.com/baserow/baserow/issues](https://github.com/baserow/baserow/issues)
- **Railway Docs**: [docs.railway.com](https://docs.railway.com/)

## Contributing

Want to improve this template?

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

### Areas for Improvement
- Add more environment variable options
- Improve documentation
- Add monitoring templates
- Optimize for specific use cases

---

For questions or issues, please create an issue in the repository or visit our community forum.