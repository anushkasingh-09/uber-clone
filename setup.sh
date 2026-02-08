#!/bin/bash

# Uber Clone Setup Script
# This script helps set up the project quickly

echo "🚗 Uber Clone - Setup Script"
echo "=============================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    echo "   Download from: https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js version: $(node --version)"
echo "✅ npm version: $(npm --version)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
echo ""

echo "Installing root dependencies..."
npm install

echo ""
echo "Installing backend dependencies..."
cd Backend
npm install
cd ..

echo ""
echo "Installing frontend dependencies..."
cd frontend
npm install
cd ..

echo ""
echo "✅ All dependencies installed successfully!"
echo ""

# Setup environment files
echo "⚙️  Setting up environment files..."
echo ""

if [ ! -f Backend/.env ]; then
    echo "Creating Backend/.env from template..."
    cp Backend/.env.example Backend/.env
    echo "✅ Backend/.env created"
    echo "⚠️  Please update Backend/.env with your credentials:"
    echo "   - MongoDB connection string"
    echo "   - JWT secret key"
    echo "   - Google Maps API key"
else
    echo "ℹ️  Backend/.env already exists"
fi

echo ""

if [ ! -f frontend/.env ]; then
    echo "Creating frontend/.env from template..."
    cp frontend/.env.example frontend/.env
    echo "✅ frontend/.env created"
else
    echo "ℹ️  frontend/.env already exists"
fi

echo ""
echo "=============================="
echo "✅ Setup Complete!"
echo "=============================="
echo ""
echo "📋 Next Steps:"
echo ""
echo "1. Update Backend/.env with your credentials:"
echo "   - Get MongoDB connection string from: https://www.mongodb.com/atlas"
echo "   - Get Google Maps API key from: https://console.cloud.google.com/"
echo ""
echo "2. Create database index (after MongoDB is connected):"
echo "   db.captains.createIndex({ \"location\": \"2dsphere\" })"
echo ""
echo "3. Start the application:"
echo "   npm run dev"
echo ""
echo "4. Access the application:"
echo "   Frontend: http://localhost:5173"
echo "   Backend:  http://localhost:3000"
echo ""
echo "📚 For more information, see README.md"
echo ""
