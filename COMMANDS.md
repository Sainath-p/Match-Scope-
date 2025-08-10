# 🚀 MatchScope - Quick Commands Reference

## Development Commands

### Setup and Installation
```bash
npm run setup              # Install all dependencies
health-check.bat           # Check project health (Windows)
```

### Development
```bash
npm run dev                # Start both client and server in development mode
npm run client:dev         # Start only client (Vite dev server)
npm run server:dev         # Start only server (Node.js with nodemon)
```

### Building
```bash
build.bat                  # Build for production (Windows)
build.sh                   # Build for production (Linux/macOS)
npm run build              # Build both client and server
npm run client:build       # Build only client
npm run server:build       # Build only server
```

### Production Deployment
```bash
deploy.bat                 # Deploy with Docker (Windows)
deploy.sh                  # Deploy with Docker (Linux/macOS)
```

### Maintenance
```bash
cleanup.bat                # Clean temporary files (Windows)
cleanup.sh                 # Clean temporary files (Linux/macOS)
```

## URLs (Development)
- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:3001
- **Health Check**: http://localhost:3001/api/health

## URLs (Production/Docker)
- **Frontend**: http://localhost:8080
- **Backend API**: http://localhost:3001
- **Health Check**: http://localhost:3001/api/health

## Key Files
- `DEPLOYMENT.md` - Comprehensive deployment guide
- `README.md` - Main project documentation
- `docker-compose.yml` - Docker configuration
- `.env.example` files - Environment variable templates

## Quick Start

1. **Development**:
   ```bash
   npm run setup
   npm run dev
   ```

2. **Production**:
   ```bash
   build.bat
   deploy.bat
   ```

## Need Help?
- Check `DEPLOYMENT.md` for detailed deployment instructions
- Run `health-check.bat` to diagnose issues
- Check logs in the terminal where you ran the commands
