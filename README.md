# 🚗 Uber Clone App

A full-stack ride-sharing application with real-time features built using React, Node.js, Express, MongoDB, and Socket.io.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Node](https://img.shields.io/badge/node-%3E%3D14.0.0-brightgreen)
![React](https://img.shields.io/badge/react-18.3.1-blue)

## 📋 Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Running the Application](#running-the-application)
- [API Documentation](#api-documentation)
- [Project Structure](#project-structure)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- 👤 User and Captain (Driver) registration/authentication
- 🚕 Real-time ride booking and tracking
- 📍 Live location updates with Google Maps integration
- 💰 Dynamic fare calculation based on distance and vehicle type
- 🔐 JWT-based authentication and authorization
- 🔄 Real-time communication using Socket.io
- 📱 Responsive UI built with Tailwind CSS
- 🗺️ Google Maps autocomplete and geocoding
- 🚗 Multiple vehicle types (Car, Motorcycle, Auto)
- 🔢 OTP-based ride verification

## 🛠️ Tech Stack

### Frontend
- **React 18** - UI library
- **Vite** - Build tool and dev server
- **Tailwind CSS** - Utility-first CSS framework
- **React Router** - Client-side routing
- **Socket.io Client** - Real-time communication
- **Axios** - HTTP client
- **Google Maps API** - Maps and location services
- **GSAP** - Animation library

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - NoSQL database
- **Mongoose** - MongoDB ODM
- **Socket.io** - Real-time bidirectional communication
- **JWT** - Authentication tokens
- **bcrypt** - Password hashing
- **Express Validator** - Request validation

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** (v14 or higher) - [Download](https://nodejs.org/)
- **npm** or **yarn** - Comes with Node.js
- **MongoDB** - [Local installation](https://www.mongodb.com/try/download/community) or [MongoDB Atlas](https://www.mongodb.com/atlas) (recommended)
- **Google Maps API Key** - [Get it here](https://console.cloud.google.com/)
- **Git** - [Download](https://git-scm.com/)

## 🚀 Installation

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/uber-clone.git
cd uber-clone
```

### 2. Install All Dependencies

Install dependencies for both frontend and backend:

```bash
npm run install-all
```

Or install manually:

```bash
# Install root dependencies
npm install

# Install backend dependencies
cd Backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
```

## ⚙️ Configuration

### Backend Configuration

1. Navigate to the Backend directory:
```bash
cd Backend
```

2. Create a `.env` file by copying the example:
```bash
cp .env.example .env
```

3. Update the `.env` file with your credentials:

```env
# MongoDB Connection String
DB_CONNECT=mongodb+srv://username:password@cluster.mongodb.net/uber-clone?retryWrites=true&w=majority

# JWT Secret (use a strong random string)
JWT_SECRET=your_super_secret_jwt_key_here

# Google Maps API Key
GOOGLE_MAPS_API=your_google_maps_api_key_here

# Server Port
PORT=3000
```

### Frontend Configuration

1. Navigate to the frontend directory:
```bash
cd frontend
```

2. Create a `.env` file by copying the example:
```bash
cp .env.example .env
```

3. Update if needed (default should work):
```env
VITE_BASE_URL=http://localhost:3000
```

### Setting Up MongoDB Atlas (Recommended)

1. Go to [MongoDB Atlas](https://www.mongodb.com/atlas)
2. Create a free account and new cluster
3. Create a database user with read/write permissions
4. Whitelist your IP address (or use 0.0.0.0/0 for development)
5. Get your connection string and update `DB_CONNECT` in Backend/.env

### Setting Up Google Maps API

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing
3. Enable the following APIs:
   - Maps JavaScript API
   - Geocoding API
   - Places API
   - Directions API
4. Create credentials (API Key)
5. (Optional) Restrict the API key for security
6. Update `GOOGLE_MAPS_API` in Backend/.env

### Create Database Index

After MongoDB is connected, create a geospatial index for location-based queries:

**Using MongoDB Shell:**
```javascript
use uber-clone
db.captains.createIndex({ "location": "2dsphere" })
```

**Using MongoDB Compass:**
- Connect to your database
- Navigate to the `captains` collection
- Create index: `{ "location": "2dsphere" }`

## 🏃 Running the Application

### Development Mode

Run both frontend and backend concurrently from the root directory:

```bash
npm run dev
```

Or run them separately:

**Backend:**
```bash
cd Backend
npm run dev
```
Backend will run on http://localhost:3000

**Frontend:**
```bash
cd frontend
npm run dev
```
Frontend will run on http://localhost:5173

### Production Mode

**Build Frontend:**
```bash
cd frontend
npm run build
```

**Start Backend:**
```bash
cd Backend
npm start
```

## 📚 API Documentation

Detailed API documentation is available in [Backend/README.md](Backend/README.md)

### Quick API Reference

### Quick API Reference

#### User Endpoints
- POST `/users/register` - Register a new user
- POST `/users/login` - Login user
- GET `/users/profile` - Get user profile
- GET `/users/logout` - Logout user

#### Captain Endpoints
- POST `/captains/register` - Register a new captain
- POST `/captains/login` - Login captain
- GET `/captains/profile` - Get captain profile
- GET `/captains/logout` - Logout captain

#### Ride Endpoints
- POST `/rides/create` - Create a new ride
- POST `/rides/confirm` - Confirm ride
- POST `/rides/start-ride` - Start ride
- POST `/rides/end-ride` - End ride
- GET `/rides/get-fare` - Get fare estimate

#### Maps Endpoints
- GET `/maps/get-coordinates` - Get coordinates for address
- GET `/maps/get-suggestions` - Get autocomplete suggestions
- GET `/maps/get-distance-time` - Get distance and time between locations

## 📁 Project Structure

```
uber-clone/
├── Backend/
│   ├── controllers/       # Request handlers
│   ├── db/               # Database configuration
│   ├── middlewares/      # Auth and other middlewares
│   ├── models/           # Mongoose models
│   ├── routes/           # API routes
│   ├── services/         # Business logic
│   ├── .env.example      # Environment variables template
│   ├── app.js            # Express app configuration
│   ├── server.js         # Server entry point
│   └── socket.js         # Socket.io configuration
├── frontend/
│   ├── src/
│   │   ├── components/   # React components
│   │   ├── context/      # React context providers
│   │   ├── pages/        # Page components
│   │   ├── App.jsx       # Main app component
│   │   └── main.jsx      # Entry point
│   ├── .env.example      # Environment variables template
│   └── vite.config.js    # Vite configuration
├── .gitignore
├── LICENSE
├── README.md
├── CONTRIBUTING.md
└── package.json
```

## 🧪 Testing the Application

### Test User Flow

1. **Register as User:**
   - Navigate to http://localhost:5173/signup
   - Fill in the registration form
   - Login with credentials

2. **Book a Ride:**
   - Enter pickup location
   - Enter destination
   - Select vehicle type
   - Confirm booking

### Test Captain Flow

1. **Register as Captain:**
   - Navigate to http://localhost:5173/captain-signup
   - Fill in registration form with vehicle details
   - Login with credentials

2. **Accept Rides:**
   - View incoming ride requests
   - Accept a ride
   - Start and complete the ride

## 🔧 Troubleshooting

### Recent Fixes (v1.1)

**✅ Login Issues Resolved:**
- Fixed CORS configuration to allow credentials
- Added proper error handling in all login/signup forms
- Fixed vehicle type validation in captain signup
- Removed invalid package dependencies
- Added comprehensive error messages

**For detailed troubleshooting, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md)**

### Common Issues

**Database Connection Failed:**
- Verify MongoDB is running
- Check connection string in `.env`
- Ensure IP is whitelisted in MongoDB Atlas
- Verify database user credentials

**Google Maps Not Loading:**
- Verify API key is correct
- Check if required APIs are enabled
- Review API key restrictions
- Check browser console for errors

**Socket Connection Issues:**
- Ensure both servers are running
- Check CORS configuration
- Verify port numbers match
- Check firewall settings

**Authentication Errors:**
- Verify JWT_SECRET is set
- Check token expiration
- Clear browser cookies/localStorage
- Re-login to get new token

## 🌟 Features Implemented

- ✅ User registration and authentication
- ✅ Captain registration and authentication  
- ✅ Real-time ride booking system
- ✅ Live location tracking
- ✅ Google Maps integration
- ✅ Socket.io real-time communication
- ✅ JWT-based security
- ✅ Responsive UI design
- ✅ Dynamic fare calculation
- ✅ OTP generation for rides
- ✅ Captain location updates
- ✅ Ride status management

## 🤝 Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- Your Name - Initial work

## 🙏 Acknowledgments

- Google Maps API for location services
- Socket.io for real-time features
- MongoDB for database
- React and Vite for frontend
- Express.js for backend

## 📞 Support

For support, email your-email@example.com or open an issue in the repository.

## 🔮 Future Enhancements

- [ ] Payment gateway integration
- [ ] Ride history and receipts
- [ ] Rating and review system
- [ ] Push notifications
- [ ] Multi-language support
- [ ] Admin dashboard
- [ ] Analytics and reporting
- [ ] In-app chat between user and captain
- [ ] Ride scheduling
- [ ] Promo codes and discounts

---

Made with ❤️ by ANUSHKA SINGH