# Troubleshooting Guide

## Common Issues and Solutions

### 1. Login Not Working

#### Symptoms
- Login button doesn't respond
- Error messages in console
- Redirects don't work

#### Solutions

**Check Backend is Running**
```bash
# Backend should be running on port 3000
cd Backend
npm run dev
```

**Check Frontend is Running**
```bash
# Frontend should be running on port 5173
cd frontend
npm run dev
```

**Verify Environment Variables**
- Backend: Check `Backend/.env` has correct values
- Frontend: Check `frontend/.env` has `VITE_BASE_URL=http://localhost:3000`

**Check MongoDB Connection**
- Ensure MongoDB connection string in `Backend/.env` is correct
- Check MongoDB Atlas allows connections from your IP
- Verify database user credentials are correct

**CORS Issues**
- Backend now configured with CORS credentials support
- Frontend should send requests to `http://localhost:3000`
- Check browser console for CORS errors

### 2. Database Connection Failed

#### Symptoms
- "DB Connection Error" in backend console
- Cannot register or login users

#### Solutions

**MongoDB Atlas Setup**
1. Go to https://www.mongodb.com/atlas
2. Create a free cluster
3. Add your IP address to Network Access
4. Create a database user
5. Get connection string and update `Backend/.env`

**Local MongoDB**
```bash
# If using local MongoDB
DB_CONNECT=mongodb://localhost:27017/uber-clone
```

### 3. Google Maps Not Working

#### Symptoms
- Maps don't load
- Location features don't work

#### Solutions

**Get Google Maps API Key**
1. Go to https://console.cloud.google.com/
2. Create a new project
3. Enable these APIs:
   - Maps JavaScript API
   - Geocoding API
   - Places API
   - Directions API
4. Create credentials (API Key)
5. Update `Backend/.env` with your API key

### 4. Port Already in Use

#### Symptoms
- "Port 3000 is already in use"
- "Port 5173 is already in use"

#### Solutions

**Windows**
```cmd
# Find process using port 3000
netstat -ano | findstr :3000

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

**Change Port**
- Backend: Update `PORT` in `Backend/.env`
- Frontend: Update `VITE_BASE_URL` in `frontend/.env`

### 5. Dependencies Installation Failed

#### Symptoms
- npm install errors
- Module not found errors

#### Solutions

**Clear npm cache**
```bash
npm cache clean --force
```

**Delete node_modules and reinstall**
```bash
# Backend
cd Backend
rmdir /s /q node_modules
del package-lock.json
npm install

# Frontend
cd frontend
rmdir /s /q node_modules
del package-lock.json
npm install
```

### 6. Token/Authentication Issues

#### Symptoms
- "Unauthorized" errors
- Logged out immediately after login
- Token not persisted

#### Solutions

**Clear Browser Storage**
1. Open browser DevTools (F12)
2. Go to Application/Storage tab
3. Clear Local Storage
4. Clear Cookies
5. Refresh page

**Check JWT Secret**
- Ensure `JWT_SECRET` is set in `Backend/.env`
- Should be a long random string

### 7. Build/Production Issues

#### Symptoms
- Build fails
- Production deployment errors

#### Solutions

**Frontend Build**
```bash
cd frontend
npm run build
```

**Check Environment Variables**
- Production needs different URLs
- Update `VITE_BASE_URL` for production backend
- Update `FRONTEND_URL` in backend for production frontend

### 8. Socket Connection Issues

#### Symptoms
- Real-time features don't work
- Socket connection errors

#### Solutions

**Check Socket.io Configuration**
- Backend socket server runs on same port as HTTP server
- Frontend should connect to same URL as API

**Firewall/Network**
- Check firewall allows WebSocket connections
- Some networks block WebSocket traffic

## Testing Checklist

Before deploying, test these features:

- [ ] User Registration
- [ ] User Login
- [ ] Captain Registration
- [ ] Captain Login
- [ ] User Profile Access
- [ ] Captain Profile Access
- [ ] Logout Functionality
- [ ] Protected Routes
- [ ] Token Persistence
- [ ] Database Connection
- [ ] API Endpoints
- [ ] CORS Configuration

## Getting Help

If issues persist:

1. Check browser console for errors (F12)
2. Check backend terminal for errors
3. Verify all environment variables are set
4. Ensure MongoDB is accessible
5. Test API endpoints with Postman/Thunder Client
6. Check network tab in browser DevTools

## Quick Test Commands

```bash
# Test Backend API
curl http://localhost:3000

# Test User Registration
curl -X POST http://localhost:3000/users/register ^
  -H "Content-Type: application/json" ^
  -d "{\"fullname\":{\"firstname\":\"Test\",\"lastname\":\"User\"},\"email\":\"test@example.com\",\"password\":\"password123\"}"

# Test User Login
curl -X POST http://localhost:3000/users/login ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"test@example.com\",\"password\":\"password123\"}"
```

## Environment Variables Reference

### Backend (.env)
```env
DB_CONNECT=mongodb+srv://username:password@cluster.mongodb.net/uber-clone
JWT_SECRET=your_secure_random_string_here
GOOGLE_MAPS_API=your_google_maps_api_key
PORT=3000
FRONTEND_URL=http://localhost:5173
```

### Frontend (.env)
```env
VITE_BASE_URL=http://localhost:3000
```
