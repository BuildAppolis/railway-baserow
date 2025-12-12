# Railway Deployment Guide

## Quick Deploy

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/template/baserow)

Click the button above to deploy Baserow on Railway instantly.

## Manual Deployment

### Prerequisites

- Railway account (free tier available)
- GitHub account (for repository linking)

### Steps

1. **Fork this repository**
   ```bash
   # Fork the repository on GitHub first
   git clone https://github.com/YOUR_USERNAME/railway-baserow-template.git
   cd railway-baserow-template
   ```

2. **Deploy to Railway**
   - Log in to [Railway](https://railway.com)
   - Click "New Project" → "Deploy from GitHub repo"
   - Select this repository
   - Configure any additional environment variables if needed
   - Click "Deploy"

3. **Configure Environment**
   The template will automatically generate secure values for:
   - `BASEROW_PUBLIC_URL`: Your Railway domain
   - `SECRET_KEY`: Generated secret key
   - `DATABASE_URL`: PostgreSQL connection
   - `REDIS_URL`: Redis connection

4. **Access Your Instance**
   Once deployed, your Baserow instance will be available at your Railway URL.

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `BASEROW_PUBLIC_URL` | Railway Domain | Public URL for Baserow |
| `SECRET_KEY` | Auto-generated | Security secret key |
| `DATABASE_URL` | PostgreSQL URL | Database connection |
| `REDIS_URL` | Redis URL | Cache connection |

### Advanced Configuration

#### Email Setup
```env
EMAIL_SMTP=True
EMAIL_SMTP_HOST=smtp.gmail.com
EMAIL_SMTP_PORT=587
EMAIL_SMTP_USER=your-email@gmail.com
EMAIL_SMTP_PASSWORD=your-app-password
EMAIL_SMTP_USE_TLS=True
```

#### External Storage (Optional)
```env
AWS_ACCESS_KEY_ID=your-access-key
AWS_SECRET_ACCESS_KEY=your-secret-key
AWS_STORAGE_BUCKET_NAME=your-bucket
AWS_S3_REGION_NAME=us-east-1
```

#### Production Settings
```env
BASEROW_JWT_EXPIRATION_MINUTES=60
BASEROW_WEBHOOKS_REQUEST_TIMEOUT_SECONDS=30
DISABLE_ANONYMOUS_PUBLIC_VIEW_WS_CONNECTIONS=false
```

### Monitoring and Logs

- **Logs**: View logs in Railway dashboard under your service
- **Metrics**: Monitor resource usage and performance
- **Health Checks**: Built-in health checks verify service status

### Scaling

To scale your Baserow deployment:

1. **Go to Settings**: In Railway service settings
2. **Adjust Resources**: Increase CPU and RAM as needed
3. **Storage**: Configure persistent storage volume size
4. **Instances**: Add multiple instances for load balancing

### Backup Strategy

Railway provides automated database backups. For additional safety:

1. **Regular Exports**: Export your databases regularly
2. **File Backups**: Store important files externally
3. **Version Control**: Keep your configuration in Git

### Troubleshooting

#### Common Issues

1. **Deployment Fails**
   - Check Railway build logs
   - Verify environment variables
   - Ensure resource limits are sufficient

2. **Database Connection Errors**
   - Verify DATABASE_URL format
   - Check PostgreSQL service status
   - Review network connectivity

3. **High Memory Usage**
   - Increase allocated RAM in settings
   - Optimize database queries
   - Clear cached data

#### Getting Help

- [Railway Documentation](https://docs.railway.com/)
- [Baserow Documentation](https://baserow.io/docs/)
- [Community Forum](https://community.baserow.io/)
- [GitHub Issues](https://github.com/baserow/baserow/issues)

### Security Best Practices

1. **Change Default Passwords**: Always use strong, unique passwords
2. **Enable HTTPS**: Railway automatically provides SSL
3. **Regular Updates**: Keep your deployment updated
4. **Access Control**: Limit who can access your instance
5. **Monitor Logs**: Regularly review access logs

### Migration from Self-Hosted

To migrate from a self-hosted Baserow instance:

1. **Export Data**: Use Baserow's export functionality
2. **Backup Database**: Create a full database backup
3. **Import Data**: Import into your Railway deployment
4. **Update DNS**: Point your domain to Railway

### Custom Domains

1. **Add Custom Domain**: In Railway project settings
2. **Configure DNS**: Add CNAME record
3. **SSL Certificate**: Railway provides automatic SSL
4. **Update Baserow**: Set `BASEROW_PUBLIC_URL` to your domain

---

For additional questions or support, please refer to the main README or create an issue in the repository.