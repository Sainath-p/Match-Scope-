# MatchScope 🌟

A beautiful, responsive full-stack web application that predicts marriage compatibility based on astrology and fun mindset games.

![MatchScope](https://img.shields.io/badge/Version-1.0.0-brightgreen)
![Node.js](https://img.shields.io/badge/Node.js-16%2B-green)
![React](https://img.shields.io/badge/React-18-blue)
![TypeScript](https://img.shields.io/badge/TypeScript-5.0-blue)

## ✨ Features

- 🌙 **Astrology Compatibility**: Calculate compatibility based on zodiac signs, birth charts, and planetary positions
- 🎮 **Mindset Game**: Interactive personality assessment to determine relationship compatibility
- 👤 **User Profiles**: Create and manage personal profiles with astrological data
- 📊 **Match History**: Track and review past compatibility assessments
- 📱 **Responsive Design**: Beautiful UI that works on all devices
- 🔒 **Secure Authentication**: User registration and login system
- 🚀 **Production Ready**: Docker deployment with Nginx reverse proxy

## 🛠️ Tech Stack

### Frontend
- **React 18** with TypeScript
- **Vite** for fast development and building
- **Tailwind CSS** for responsive styling
- **React Router** for client-side routing
- **Axios** for API communication
- **React Hook Form** for form handling

### Backend
- **Node.js** with Express and TypeScript
- **JSON file storage** for data persistence
- **JWT** authentication
- **bcryptjs** for password hashing
- **Helmet** for security headers
- **CORS** enabled for cross-origin requests

### DevOps
- **Docker** for containerization
- **Nginx** for production serving
- **Docker Compose** for orchestration

## 🚀 Quick Start

### Development Mode

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd matchscope
   ```

2. **Install dependencies**:
   ```bash
   npm run setup
   ```

3. **Configure environment variables**:
   ```bash
   # Copy environment files
   cp server/.env.example server/.env
   cp client/.env.example client/.env
   
   # Update with your values if needed (defaults work for development)
   ```

4. **Start development servers**:
   ```bash
   npm run dev
   ```

5. **Access the application**:
   - 🌐 Frontend: http://localhost:5173
   - 🔧 Backend API: http://localhost:3001
   - 📊 Health Check: http://localhost:3001/api/health

### Production Deployment

#### 🌟 GitHub + Vercel (Recommended - FREE)
Deploy your app to the internet for free in minutes!

```bash
# Windows - Setup and deploy to GitHub
github-setup.bat

# Then deploy on Vercel (free):
# 1. Visit vercel.com and sign in with GitHub
# 2. Import your repository 
# 3. Your app is live! 🎉
```

**See [GITHUB-DEPLOYMENT.md](./GITHUB-DEPLOYMENT.md) for complete GitHub deployment guide**

#### Quick Docker Deployment (Local)
```bash
# Windows
build.bat && deploy.bat

# Linux/macOS
./build.sh && ./deploy.sh
```

#### Manual Production Setup
See [DEPLOYMENT.md](./DEPLOYMENT.md) for comprehensive deployment instructions including:
- Traditional server deployment
- Cloud platform deployment (Vercel, Heroku, Railway)
- Environment configuration
- Security checklist
- Monitoring and maintenance

Access deployed application:
- 🌐 **GitHub/Vercel**: `https://your-project-name.vercel.app`
- 🐳 **Docker (local)**: http://localhost:8080
- 🔧 **API**: Available at `/api` endpoint

#### Using Docker (Recommended)

1. **Quick deployment**:
   ```bash
   # Linux/macOS
   ./deploy.sh
   
   # Windows
   deploy.bat
   ```

2. **Manual Docker deployment**:
   ```bash
   docker-compose build
   docker-compose up -d
   ```

3. **Access production app**:
   - 🌐 Application: http://localhost:8080
   - 🔧 API: http://localhost:3001

## 📁 Project Structure

```
matchscope/
├── client/                 # React frontend
│   ├── src/
│   │   ├── components/     # Reusable UI components
│   │   ├── pages/         # Page components
│   │   ├── contexts/      # React contexts
│   │   ├── utils/         # Utility functions & API
│   │   └── types/         # TypeScript type definitions
│   ├── public/            # Static assets
│   └── dist/              # Built application
├── server/                # Express backend
│   ├── src/
│   │   ├── routes/        # API route handlers
│   │   ├── middleware/    # Express middleware
│   │   └── database/      # Database utilities
│   └── dist/              # Compiled TypeScript
├── docker-compose.yml     # Container orchestration
├── Dockerfile            # Container definition
├── nginx.conf            # Production web server config
└── deploy.sh/.bat        # Deployment scripts
```

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login

### User Management
- `GET /api/user/profile` - Get user profile
- `PUT /api/user/profile` - Update user profile

### Compatibility Analysis
- `POST /api/compatibility/astrology` - Calculate astrology compatibility
- `POST /api/compatibility/mindset` - Process mindset game results
- `GET /api/compatibility/history` - Get match history

### System
- `GET /api/health` - Health check endpoint

## 💻 Development

The application runs in development mode with hot reloading enabled for both frontend and backend.

### Available Scripts

#### Root Level
- `npm run dev` - Start both client and server in development mode
- `npm run build` - Build both client and server for production
- `npm run start` - Start production server
- `npm run setup` - Install all dependencies

#### Client
- `npm run dev` - Start Vite development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build
- `npm run lint` - Run ESLint
- `npm run type-check` - Run TypeScript type checking

#### Server
- `npm run dev` - Start development server with nodemon
- `npm run build` - Compile TypeScript to JavaScript
- `npm run start` - Start production server
- `npm run type-check` - Run TypeScript type checking

## 🔧 Environment Variables

### Server (.env)
```bash
PORT=3001                                    # Server port
NODE_ENV=development                         # Environment mode
JWT_SECRET=your-super-secret-jwt-key        # JWT signing secret
DATABASE_PATH=./database.json               # Database file path
CORS_ORIGIN=http://localhost:5173          # Allowed CORS origins
```

### Client (.env)
```bash
VITE_API_URL=http://localhost:3001         # Backend API URL
VITE_APP_NAME=MatchScope                   # Application name
VITE_APP_VERSION=1.0.0                     # Application version
```

## 🐳 Docker Deployment

The application includes a complete Docker setup for production deployment:

### Services
- **matchscope-server**: Node.js backend API
- **matchscope-web**: Nginx web server serving the React app

### Volumes
- **matchscope-data**: Persistent storage for database

### Health Checks
- Server health endpoint monitoring
- Automatic container restart on failure

## 🔍 Troubleshooting

### Common Issues

1. **Port already in use**
   ```bash
   # Find process using port
   netstat -ano | findstr :3001
   # Kill the process (Windows)
   taskkill /PID <PID> /F
   ```

2. **PostCSS/Tailwind errors**
   - Ensure only one `postcss.config` file exists
   - Clear node_modules and reinstall: `npm run setup`

3. **TypeScript compilation errors**
   ```bash
   # Check for TypeScript errors
   npm run type-check
   ```

4. **Docker build issues**
   ```bash
   # Clean Docker cache
   docker system prune -f
   docker-compose build --no-cache
   ```

### Development Tips

- Use `npm run dev` for hot reloading in development
- Check browser console for frontend errors
- Check terminal output for backend errors
- Ensure both servers are running on different ports

## 🧪 Testing

```bash
# Run all tests
npm test

# Run client tests
cd client && npm test

# Run server tests  
cd server && npm test

# Run linting
npm run lint
```

## 🚀 Production Considerations

### Security
- Change JWT_SECRET in production
- Use HTTPS in production
- Configure proper CORS origins
- Set up rate limiting
- Use environment variables for sensitive data

### Performance
- Enable gzip compression (included in nginx config)
- Optimize images and assets
- Use CDN for static assets
- Monitor application performance

### Monitoring
- Set up application logging
- Monitor health endpoints
- Set up error tracking
- Monitor resource usage

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/new-feature`
3. Commit changes: `git commit -am 'Add new feature'`
4. Push to branch: `git push origin feature/new-feature`
5. Submit a Pull Request

### Development Guidelines
- Follow TypeScript best practices
- Use meaningful commit messages
- Add tests for new features
- Update documentation as needed
- Follow the existing code style

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **MatchScope Team** - Initial work

## 🙏 Acknowledgments

- React and Vite communities
- Tailwind CSS for beautiful styling
- Express.js for robust backend framework
- The open-source community

---

Made with ❤️ by the MatchScope Team
