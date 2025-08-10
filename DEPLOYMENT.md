# 🚀 MatchScope Deployment Guide

## Quick Deployment Options

### Option 1: Docker Deployment (Recommended)
This is the easiest way to deploy MatchScope in production.

#### Prerequisites
- Docker and Docker Compose installed
- 2GB+ RAM available
- Ports 8080 and 3001 available

#### Windows Deployment
```cmd
# Clone and navigate to project
git clone <your-repo-url>
cd matchscope

# Run the deployment script
deploy.bat
```

#### Linux/macOS Deployment
```bash
# Clone and navigate to project
git clone <your-repo-url>
cd matchscope

# Make script executable and run
chmod +x deploy.sh
./deploy.sh
```

**Access your application:**
- Frontend: http://localhost:8080
- API: http://localhost:3001/api/health

### Option 2: Traditional Server Deployment

#### Prerequisites
- Node.js 18+ installed
- npm or yarn package manager
- Nginx (for production serving)

#### Step-by-step Deployment

1. **Install dependencies and build:**
```bash
npm run setup
npm run build
```

2. **Configure environment variables:**
```bash
# Copy and edit server environment
cp server/.env.example server/.env

# Update these values in server/.env:
NODE_ENV=production
JWT_SECRET=your-super-secure-jwt-secret-key
PORT=3001
DATABASE_PATH=/path/to/your/database.json
CORS_ORIGIN=https://yourdomain.com
```

3. **Start the server:**
```bash
npm run start
```

4. **Serve the frontend:**
   - Copy `client/dist` to your web server root
   - Configure your web server to serve static files
   - Set up reverse proxy to API (port 3001)

### Option 3: Cloud Platform Deployment

#### Vercel (Frontend) + Railway/Render (Backend)

**Frontend on Vercel:**
1. Connect your GitHub repo to Vercel
2. Set build command: `cd client && npm run build`
3. Set output directory: `client/dist`
4. Set environment variables:
   ```
   VITE_API_URL=https://your-api-domain.com
   ```

**Backend on Railway/Render:**
1. Connect your GitHub repo
2. Set start command: `cd server && npm start`
3. Set environment variables (see above)
4. Ensure database persistence with volume mounting

#### Heroku Deployment

**Prepare for Heroku:**
1. Create a `Procfile` in root:
   ```
   web: cd server && npm start
   ```

2. Add heroku-postbuild script to root `package.json`:
   ```json
   {
     "scripts": {
       "heroku-postbuild": "npm run build"
     }
   }
   ```

**Deploy:**
```bash
heroku create your-app-name
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=your-secret-key
git push heroku main
```

## 🔧 Production Configuration

### Environment Variables

**Server (.env):**
```bash
NODE_ENV=production
PORT=3001
JWT_SECRET=your-super-secure-random-key-min-32-chars
DATABASE_PATH=./database.json
CORS_ORIGIN=https://yourdomain.com,https://www.yourdomain.com
```

**Client (.env):**
```bash
VITE_API_URL=https://your-api-domain.com
VITE_APP_NAME=MatchScope
VITE_APP_VERSION=1.0.0
```

### Security Checklist

- [ ] Change default JWT_SECRET to a strong random key (32+ characters)
- [ ] Set proper CORS_ORIGIN for your domain
- [ ] Use HTTPS in production
- [ ] Set up rate limiting (already configured)
- [ ] Secure database file permissions
- [ ] Set up monitoring and logging
- [ ] Configure backup strategy for database.json

### Performance Optimization

- [ ] Enable gzip compression (included in nginx config)
- [ ] Set up CDN for static assets
- [ ] Monitor application performance
- [ ] Set up health checks
- [ ] Configure log rotation

## 📊 Monitoring

### Health Checks
- Backend: `GET /api/health`
- Check database connectivity
- Monitor response times

### Logging
- Error logs: Check server console/logs
- Access logs: Configure nginx/reverse proxy
- Application metrics: Consider adding APM tools

## 🔄 Updates and Maintenance

### Updating the Application
```bash
# Pull latest changes
git pull origin main

# For Docker deployment
docker-compose down
docker-compose build --no-cache
docker-compose up -d

# For traditional deployment
npm run build
# Restart your server process
```

### Database Backups
```bash
# Backup database.json regularly
cp database.json database.backup.$(date +%Y%m%d).json

# Set up automated backups with cron
0 2 * * * cp /path/to/database.json /path/to/backups/database.backup.$(date +\%Y\%m\%d).json
```

## 🆘 Troubleshooting

### Common Issues

1. **Port conflicts:**
   - Change PORT in .env file
   - Kill existing processes: `netstat -ano | findstr :3001`

2. **CORS errors:**
   - Update CORS_ORIGIN in server/.env
   - Ensure no trailing slashes in URLs

3. **Database issues:**
   - Check file permissions for database.json
   - Ensure DATABASE_PATH is writable

4. **Build failures:**
   - Clear node_modules: `rm -rf node_modules && npm install`
   - Check Node.js version compatibility

### Getting Help
- Check logs: `docker-compose logs` (Docker) or server console
- Verify environment variables are set correctly
- Ensure all ports are accessible
- Check firewall/security group settings

## 📈 Scaling Considerations

For high-traffic deployments:
- Move from JSON file to PostgreSQL/MongoDB
- Set up Redis for session management
- Use load balancers for multiple server instances
- Implement horizontal scaling with container orchestration
- Add caching layers (Redis, CloudFlare)
