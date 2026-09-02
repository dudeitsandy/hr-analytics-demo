# 🚀 Railway Deployment Guide for MrBeast HRIS Analytics

This guide will walk you through deploying your HRIS analytics application to Railway.

## Prerequisites

1. **Railway Account**: Sign up at [railway.app](https://railway.app)
2. **Node.js**: Required for Railway CLI (version 14 or higher)
3. **Git**: Your project should be in a Git repository

## Quick Deployment

### Option 1: Automated Script (Recommended)
```powershell
# Run the automated deployment script
.\deploy_to_railway.ps1
```

### Option 2: Manual Steps

#### 1. Install Railway CLI
```bash
npm install -g @railway/cli
```

#### 2. Login to Railway
```bash
railway login
```

#### 3. Initialize Project
```bash
railway init
```

#### 4. Set Environment Variables
```bash
# Set your database connection string
railway variables set DATABASE_URL="postgresql://username:password@host:port/database"

# Set production mode (disable dev authentication)
railway variables set DEV_MODE="false"
```

#### 5. Deploy
```bash
railway up
```

## Environment Variables

| Variable | Description | Required | Example |
|----------|-------------|----------|---------|
| `DATABASE_URL` | PostgreSQL connection string | ✅ | `postgresql://user:pass@host:port/db` |
| `DEV_MODE` | Development mode flag | ❌ | `false` (production) |
| `PORT` | Port number | ❌ | Set automatically by Railway |

## Database Setup

### Option 1: Railway PostgreSQL (Recommended)
1. Create a new PostgreSQL service in Railway
2. Copy the connection string from the service
3. Set it as `DATABASE_URL` environment variable

### Option 2: External Database
- Use any PostgreSQL provider (AWS RDS, DigitalOcean, etc.)
- Ensure the database is accessible from Railway's servers
- Set the connection string as `DATABASE_URL`

## Deployment Configuration

Your `railway.toml` file is already configured with:
- **Builder**: Nixpacks (automatic dependency detection)
- **Start Command**: `uvicorn api.main:app --host 0.0.0.0 --port $PORT`
- **Health Check**: `/health` endpoint
- **Restart Policy**: Automatic restart on failure

## Health Check

Your app includes a health check endpoint at `/health` that Railway uses to verify the deployment is successful.

## Monitoring & Logs

After deployment:
1. **View Logs**: `railway logs`
2. **Check Status**: `railway status`
3. **Open Dashboard**: `railway open`

## Troubleshooting

### Common Issues

1. **Build Failures**
   - Check `requirements.txt` for compatibility
   - Verify Python version compatibility

2. **Database Connection Issues**
   - Ensure `DATABASE_URL` is correct
   - Check database accessibility from Railway

3. **Port Issues**
   - Railway automatically sets the `PORT` environment variable
   - Your app is configured to use `$PORT`

### Useful Commands

```bash
# View deployment logs
railway logs

# Check deployment status
railway status

# Redeploy
railway up

# Open Railway dashboard
railway open

# View environment variables
railway variables
```

## Post-Deployment

1. **Test Your API**: Visit the provided Railway URL
2. **API Documentation**: Access `/docs` endpoint for Swagger UI
3. **Health Check**: Verify `/health` endpoint responds
4. **Database**: Ensure your database tables are created

## Security Notes

- Set `DEV_MODE=false` in production
- Use strong database passwords
- Consider adding API rate limiting
- Review CORS settings for production use

## Support

- **Railway Docs**: [docs.railway.app](https://docs.railway.app)
- **Railway Discord**: [discord.gg/railway](https://discord.gg/railway)
- **Project Issues**: Check your project repository

---

🎉 **Congratulations!** Your MrBeast HRIS Analytics app is now deployed on Railway! 