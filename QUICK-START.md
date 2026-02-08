# 🚀 Quick Start Guide

Get your Uber Clone up and running in 5 minutes!

## Prerequisites Check

- [ ] Node.js installed (v14+)
- [ ] MongoDB Atlas account (or local MongoDB)
- [ ] Google Maps API key (optional for basic testing)

## Step 1: Install Dependencies (2 minutes)

```bash
# Option A: Automated (Windows)
test-setup.bat

# Option B: Manual
cd Backend
npm install

cd ../frontend
npm install
```

## Step 2: Configure Environment (1 minute)

### Backend Configuration

Create `Backend/.env`:
```env
DB_CONNECT=mongodb+srv://your-username:your-password@cluster.mongodb.net/uber-clone
JWT_SECRET=your_super_secret_random_string_here
GOOGLE_MAPS_API=your_google_maps_api_key_or_placeholder
PORT=3000
FRONTEND_URL=http://localhost:5173
```

**Quick MongoDB Setup:**
1. Go to https://www.mongodb.com/atlas
2. Sign up (free)
3. Create cluster (free tier)
4. Get connection string
5. Paste in `DB_CONNECT`

### Frontend Configuration

Create `frontend/.env`:
```env
VITE_BASE_URL=http://localhost:3000
```

## Step 3: Start the Application (1 minute)

### Terminal 1 - Backend
```bash
cd Backend
npm run dev
```

Wait for: `✅ Connected to DB` and `Server is running on port 3000`

### Terminal 2 - Frontend
```bash
cd frontend
npm run dev
```

Wait for: `Local: http://localhost:5173`

## Step 4: Test It! (1 minute)

1. **Open Browser:** http://localhost:5173

2. **Register a User:**
   - Click "Create new Account"
   - Fill in: First Name, Last Name, Email, Password
   - Click "Create account"
   - Should redirect to home page ✅

3. **Test Login:**
   - Logout (if logged in)
   - Go to login page
   - Enter your credentials
   - Should login successfully ✅

4. **Register a Captain:**
   - Click "Sign in as Captain"
   - Click "Register as a Captain"
   - Fill in all fields including vehicle info
   - Select vehicle type
   - Click "Create Captain Account"
   - Should redirect to captain home ✅

## 🎉 Success!

If all steps worked, you're ready to:
- Develop new features
- Deploy to production
- Share with others

## ⚠️ Troubleshooting

### Backend won't start
```bash
# Check if port 3000 is in use
netstat -ano | findstr :3000

# Kill the process if needed
taskkill /PID <PID> /F
```

### Frontend won't start
```bash
# Check if port 5173 is in use
netstat -ano | findstr :5173

# Kill the process if needed
taskkill /PID <PID> /F
```

### Database connection failed
- Check MongoDB Atlas IP whitelist (add 0.0.0.0/0 for testing)
- Verify username/password in connection string
- Check if cluster is running

### Login not working
- Ensure both backend and frontend are running
- Check browser console for errors (F12)
- Verify `VITE_BASE_URL` matches backend URL
- Clear browser cache and localStorage

## 📚 Next Steps

- Read [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for detailed help
- Check [PRE-DEPLOYMENT-CHECKLIST.md](PRE-DEPLOYMENT-CHECKLIST.md) before deploying
- Review [FIXES-APPLIED.md](FIXES-APPLIED.md) to understand recent changes
- See [README.md](README.md) for full documentation

## 🔧 Validation

Run this to check your setup:
```bash
validate-setup.bat
```

## 💡 Tips

1. **Use nodemon:** Backend auto-restarts on file changes
2. **Hot reload:** Frontend auto-refreshes on file changes
3. **DevTools:** Press F12 to see console logs and network requests
4. **MongoDB Compass:** Visual tool to view your database
5. **Postman/Thunder Client:** Test API endpoints directly

## 🎯 Common First Tasks

### Add a new user manually (MongoDB)
```javascript
{
  "fullname": {
    "firstname": "John",
    "lastname": "Doe"
  },
  "email": "john@example.com",
  "password": "$2b$10$..." // Use bcrypt to hash
}
```

### Test API with curl
```bash
# Test registration
curl -X POST http://localhost:3000/users/register ^
  -H "Content-Type: application/json" ^
  -d "{\"fullname\":{\"firstname\":\"Test\",\"lastname\":\"User\"},\"email\":\"test@test.com\",\"password\":\"password123\"}"
```

### Check logs
- Backend: Terminal 1 shows all API requests
- Frontend: Browser console (F12) shows client-side logs

---

**Need Help?** Check [TROUBLESHOOTING.md](TROUBLESHOOTING.md) or open an issue!
