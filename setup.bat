@echo off
REM Uber Clone Setup Script for Windows
REM This script helps set up the project quickly

echo.
echo ========================================
echo   Uber Clone - Setup Script (Windows)
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed. Please install Node.js first.
    echo         Download from: https://nodejs.org/
    pause
    exit /b 1
)

echo [OK] Node.js is installed
node --version
echo [OK] npm is installed
npm --version
echo.

REM Install dependencies
echo ========================================
echo   Installing dependencies...
echo ========================================
echo.

echo Installing root dependencies...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to install root dependencies
    pause
    exit /b 1
)

echo.
echo Installing backend dependencies...
cd Backend
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to install backend dependencies
    cd ..
    pause
    exit /b 1
)
cd ..

echo.
echo Installing frontend dependencies...
cd frontend
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to install frontend dependencies
    cd ..
    pause
    exit /b 1
)
cd ..

echo.
echo [OK] All dependencies installed successfully!
echo.

REM Setup environment files
echo ========================================
echo   Setting up environment files...
echo ========================================
echo.

if not exist Backend\.env (
    echo Creating Backend\.env from template...
    copy Backend\.env.example Backend\.env >nul
    echo [OK] Backend\.env created
    echo [WARNING] Please update Backend\.env with your credentials:
    echo           - MongoDB connection string
    echo           - JWT secret key
    echo           - Google Maps API key
) else (
    echo [INFO] Backend\.env already exists
)

echo.

if not exist frontend\.env (
    echo Creating frontend\.env from template...
    copy frontend\.env.example frontend\.env >nul
    echo [OK] frontend\.env created
) else (
    echo [INFO] frontend\.env already exists
)

echo.
echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo Next Steps:
echo.
echo 1. Update Backend\.env with your credentials:
echo    - Get MongoDB connection string from: https://www.mongodb.com/atlas
echo    - Get Google Maps API key from: https://console.cloud.google.com/
echo.
echo 2. Create database index (after MongoDB is connected):
echo    db.captains.createIndex({ "location": "2dsphere" })
echo.
echo 3. Start the application:
echo    npm run dev
echo.
echo 4. Access the application:
echo    Frontend: http://localhost:5173
echo    Backend:  http://localhost:3000
echo.
echo For more information, see README.md
echo.
pause
