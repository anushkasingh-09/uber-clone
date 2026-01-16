npm run install-all# Uber Clone App

A full-stack Uber clone application with real-time features using React, Node.js, Express, MongoDB, and Socket.io.

## Features

- User and Captain registration/login
- Real-time ride booking
- Live location tracking
- Google Maps integration
- Socket.io for real-time communication
- JWT authentication
- Responsive UI with Tailwind CSS

## Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or cloud instance)
- Google Maps API key

## Setup Instructions

### 1. Clone the repository
```bash
git clone <repository-url>
cd uber-video
```

### 2. Backend Setup

```bash
cd Backend
npm install
```

Create a `.env` file in the Backend directory with the following variables:
```
DB_CONNECT=mongodb://localhost:27017/uber-clone
JWT_SECRET=your_jwt_secret_key_here
GOOGLE_MAPS_API=your_google_maps_api_key_here
PORT=3000
```

Start the backend server:
```bash
npm run dev
```

### 3. Frontend Setup

```bash
cd ../frontend
npm install
npm run dev
```

### 4. Database Setup

Make sure MongoDB is running. Create geospatial index for captains collection:

```javascript
db.captains.createIndex({ "location": "2dsphere" })
```

## API Endpoints

### Users
- POST `/users/register` - Register a new user
- POST `/users/login` - Login user
- GET `/users/profile` - Get user profile
- GET `/users/logout` - Logout user

### Captains
- POST `/captains/register` - Register a new captain
- POST `/captains/login` - Login captain
- GET `/captains/profile` - Get captain profile
- GET `/captains/logout` - Logout captain

### Rides
- POST `/rides/create` - Create a new ride
- POST `/rides/confirm` - Confirm ride
- POST `/rides/start-ride` - Start ride
- POST `/rides/end-ride` - End ride
- GET `/rides/get-fare` - Get fare estimate

### Maps
- GET `/maps/get-coordinates` - Get coordinates for address
- GET `/maps/get-suggestions` - Get autocomplete suggestions
- GET `/maps/get-distance-time` - Get distance and time

## Technologies Used

- **Frontend:** React, Vite, Tailwind CSS, React Router, Socket.io Client
- **Backend:** Node.js, Express.js, MongoDB, Mongoose, Socket.io
- **Authentication:** JWT, bcrypt
- **Maps:** Google Maps API
- **Real-time:** Socket.io

## 🚀 App is Running!

The Uber clone app is now running successfully:

- **Frontend:** http://localhost:5173 ✅
- **Backend:** http://localhost:3000 ✅

## ⚠️ To Make it Fully Functional - 4 Steps

### Step 1: Set up MongoDB Atlas (Free Database)

1. **Go to:** https://www.mongodb.com/atlas
2. **Sign up** for a free account
3. **Create a new project** named "uber-clone"
4. **Build a cluster** (choose FREE tier M0)
5. **Create database user:**
   - Go to Database Access → Add New Database User
   - Username: `admin`
   - Password: `your_secure_password`
   - Built-in Role: `Read and write to any database`
6. **Whitelist your IP:**
   - Go to Network Access → Add IP Address
   - Add IP Address: `0.0.0.0/0` (Allow Access from Anywhere)
7. **Get connection string:**
   - Go to Clusters → Connect → Connect your application
   - Copy the connection string
8. **Update Backend/.env:**
   ```
   DB_CONNECT=mongodb+srv://admin:your_secure_password@cluster0.xxxxx.mongodb.net/uber-clone?retryWrites=true&w=majority
   ```

### Step 2: Get Google Maps API Key

1. **Go to:** https://console.cloud.google.com/
2. **Create a new project** or select existing
3. **Enable required APIs:**
   - APIs & Services → Library
   - Enable: "Maps JavaScript API"
   - Enable: "Geocoding API"
   - Enable: "Places API"
4. **Create API Key:**
   - APIs & Services → Credentials → Create Credentials → API Key
   - **Restrict the key (recommended):**
     - Application restrictions: HTTP referrers
     - Website restrictions: `localhost:5173/*`
     - API restrictions: Maps JavaScript API, Geocoding API, Places API
5. **Update Backend/.env:**
   ```
   GOOGLE_MAPS_API=AIzaSyDxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
   ```

### Step 3: Update Environment Variables

✅ **Already done!** Updated Backend/.env with example formats:
- JWT_SECRET: `uber_clone_jwt_secret_key_2025_secure_random_string`
- DB_CONNECT: Sample MongoDB Atlas format
- GOOGLE_MAPS_API: Sample Google API key format

### Step 4: Create Database Index

After MongoDB is connected, create geospatial index for location searches:

**Option A - MongoDB Atlas (Web Interface):**
- Go to your cluster → Collections → uber-clone database
- Click "Create Index" on captains collection
- Add index: `{ "location": "2dsphere" }`

**Option B - MongoDB Shell:**
```javascript
use uber-clone
db.captains.createIndex({ "location": "2dsphere" })
```

**Option C - MongoDB Compass:**
- Connect to your cluster
- Navigate to uber-clone database → captains collection
- Create index with `{ "location": "2dsphere" }`

## 🎯 Test the App

Once all 4 steps are complete:

1. **Restart the servers:**
   ```bash
   npm run dev
   ```

2. **Test user features:**
   - Go to http://localhost:5173/signup
   - Register a new user account
   - Login and try booking a ride

3. **Test captain features:**
   - Go to http://localhost:5173/captain-signup
   - Register as a captain
   - Login to captain dashboard

4. **Test ride booking:**
   - Enter pickup and destination
   - See fare calculation
   - Book a ride and track in real-time

## 🔧 Troubleshooting

- **Database connection fails:** Check MongoDB Atlas IP whitelist and connection string
- **Maps not loading:** Verify Google API key restrictions and enabled APIs
- **Socket connection issues:** Ensure both servers are running on correct ports
- **Authentication errors:** Check JWT_SECRET is set correctly

## 🎯 Current Status

- ✅ Servers are running
- ✅ Frontend loads successfully
- ✅ Basic API endpoints available
- ⚠️ Database operations will fail until MongoDB is connected
- ⚠️ Maps features will fail until Google API key is added

## Features Implemented

- ✅ User registration and login
- ✅ Captain registration and login  
- ✅ Real-time ride booking
- ✅ Live location tracking
- ✅ Google Maps integration
- ✅ Socket.io real-time communication
- ✅ JWT authentication
- ✅ Responsive UI
- ✅ Ride fare calculation
- ✅ OTP generation for rides
- ✅ Captain location updates

## API Documentation

Detailed API documentation is available in `Backend/README.md`

## Environment Variables

Make sure to set the following environment variables in Backend/.env:

- `DB_CONNECT`: MongoDB connection string
- `JWT_SECRET`: Secret key for JWT tokens
- `GOOGLE_MAPS_API`: Google Maps API key
- `PORT`: Port for the server (default: 3000)