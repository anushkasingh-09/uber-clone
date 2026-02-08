# 📁 Project File Structure

This document outlines the essential files and folders in this repository.

## Root Directory

```
uber-clone/
├── Backend/                    # Backend Node.js application
├── frontend/                   # Frontend React application
├── .github/                    # GitHub workflows and configs
├── .gitignore                  # Git ignore rules
├── .dockerignore              # Docker ignore rules
├── docker-compose.yml         # Docker compose configuration
├── Dockerfile.backend         # Backend Docker image
├── Dockerfile.frontend        # Frontend Docker image
├── nginx.conf                 # Nginx configuration for production
├── package.json               # Root package.json with helper scripts
├── setup.bat                  # Windows setup script
├── setup.sh                   # Linux/Mac setup script
├── README.md                  # Main documentation
├── QUICK-START.md            # Quick start guide
├── TROUBLESHOOTING.md        # Troubleshooting guide
├── PRE-DEPLOYMENT-CHECKLIST.md # Deployment checklist
├── CONTRIBUTING.md           # Contribution guidelines
├── CHANGELOG.md              # Version history
├── DEPLOYMENT.md             # Deployment guide
├── SECURITY.md               # Security policies
├── TESTING.md                # Testing guide
├── FAQ.md                    # Frequently asked questions
└── LICENSE                   # MIT License
```

## Backend Structure

```
Backend/
├── controllers/              # Request handlers
│   ├── captain.controller.js
│   ├── map.controller.js
│   ├── ride.controller.js
│   └── user.controller.js
├── db/                      # Database configuration
│   └── db.js
├── middlewares/             # Express middlewares
│   └── auth.middleware.js
├── models/                  # Mongoose models
│   ├── blacklistToken.model.js
│   ├── captain.model.js
│   ├── ride.model.js
│   └── user.model.js
├── routes/                  # API routes
│   ├── captain.routes.js
│   ├── maps.routes.js
│   ├── ride.routes.js
│   └── user.routes.js
├── services/                # Business logic
│   ├── captain.service.js
│   ├── maps.service.js
│   ├── ride.service.js
│   └── user.service.js
├── .env.example            # Environment variables template
├── app.js                  # Express app configuration
├── server.js               # Server entry point
├── socket.js               # Socket.io configuration
├── package.json            # Backend dependencies
└── README.md               # Backend documentation
```

## Frontend Structure

```
frontend/
├── public/                 # Static assets
│   └── vite.svg
├── src/
│   ├── assets/            # Images and static files
│   │   └── react.svg
│   ├── components/        # Reusable React components
│   │   ├── CaptainDetails.jsx
│   │   ├── ConfirmRide.jsx
│   │   ├── ConfirmRidePopUp.jsx
│   │   ├── FinishRide.jsx
│   │   ├── LiveTracking.jsx
│   │   ├── LocationSearchPanel.jsx
│   │   ├── LookingForDriver.jsx
│   │   ├── RidePopUp.jsx
│   │   ├── VehiclePanel.jsx
│   │   └── WaitingForDriver.jsx
│   ├── context/           # React Context providers
│   │   ├── CapatainContext.jsx
│   │   ├── SocketContext.jsx
│   │   └── UserContext.jsx
│   ├── pages/             # Page components
│   │   ├── CaptainHome.jsx
│   │   ├── Captainlogin.jsx
│   │   ├── CaptainLogout.jsx
│   │   ├── CaptainProtectWrapper.jsx
│   │   ├── CaptainRiding.jsx
│   │   ├── CaptainSignup.jsx
│   │   ├── Home.jsx
│   │   ├── Riding.jsx
│   │   ├── Start.jsx
│   │   ├── UserLogin.jsx
│   │   ├── UserLogout.jsx
│   │   ├── UserProtectWrapper.jsx
│   │   └── UserSignup.jsx
│   ├── App.css            # App styles
│   ├── App.jsx            # Main app component
│   ├── index.css          # Global styles
│   └── main.jsx           # Entry point
├── .env.example           # Environment variables template
├── eslint.config.js       # ESLint configuration
├── index.html             # HTML template
├── package.json           # Frontend dependencies
├── postcss.config.js      # PostCSS configuration
├── tailwind.config.js     # Tailwind CSS configuration
├── vite.config.js         # Vite configuration
└── README.md              # Frontend documentation
```

## Essential Files Explained

### Configuration Files

- **`.gitignore`** - Specifies which files Git should ignore
- **`.dockerignore`** - Specifies which files Docker should ignore
- **`docker-compose.yml`** - Defines multi-container Docker applications
- **`Dockerfile.backend`** - Instructions to build backend Docker image
- **`Dockerfile.frontend`** - Instructions to build frontend Docker image
- **`nginx.conf`** - Nginx web server configuration for production

### Documentation Files

- **`README.md`** - Main project documentation with setup instructions
- **`QUICK-START.md`** - Fast 5-minute setup guide
- **`TROUBLESHOOTING.md`** - Solutions to common problems
- **`PRE-DEPLOYMENT-CHECKLIST.md`** - Checklist before deploying
- **`CONTRIBUTING.md`** - Guidelines for contributing to the project
- **`CHANGELOG.md`** - Record of all notable changes
- **`DEPLOYMENT.md`** - Detailed deployment instructions
- **`SECURITY.md`** - Security policies and vulnerability reporting
- **`TESTING.md`** - Testing guidelines and procedures
- **`FAQ.md`** - Frequently asked questions and answers
- **`LICENSE`** - MIT License terms

### Setup Scripts

- **`setup.bat`** - Automated setup for Windows
- **`setup.sh`** - Automated setup for Linux/Mac
- **`package.json`** - Root package with helper scripts for running both apps

### Environment Files (Not in Git)

These files are in `.gitignore` and must be created locally:

- **`Backend/.env`** - Backend environment variables
- **`frontend/.env`** - Frontend environment variables

Templates are provided:
- `Backend/.env.example`
- `frontend/.env.example`

## Files NOT Included in Repository

The following are automatically excluded via `.gitignore`:

- `node_modules/` - Dependencies (install with `npm install`)
- `.env` files - Environment variables (create from `.env.example`)
- `dist/` - Build outputs (generated with `npm run build`)
- `package-lock.json` - Lock files (generated automatically)
- Log files - `*.log`
- Editor configs - `.vscode/`, `.idea/`
- OS files - `.DS_Store`, `Thumbs.db`

## Key Directories

### `/Backend`
Contains the Node.js/Express server with:
- RESTful API endpoints
- MongoDB database models
- Authentication middleware
- Socket.io real-time communication
- Business logic services

### `/frontend`
Contains the React application with:
- User interface components
- Client-side routing
- State management with Context API
- Real-time updates with Socket.io
- Tailwind CSS styling

### `/.github`
Contains GitHub-specific files:
- Workflows for CI/CD
- Issue templates
- Pull request templates

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd uber-clone
   ```

2. **Install dependencies**
   ```bash
   npm run install-all
   ```

3. **Configure environment**
   - Copy `.env.example` to `.env` in both Backend and frontend
   - Update with your credentials

4. **Run the application**
   ```bash
   npm run dev
   ```

For detailed instructions, see [QUICK-START.md](QUICK-START.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to contribute to this project.

## License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file for details.
