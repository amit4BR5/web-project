@echo off
REM Team Task Manager - Setup Script for Windows
REM This script automates the initial setup for local development

echo.
echo 🚀 Team Task Manager - Setup Script
echo ====================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js is not installed. Please install from https://nodejs.org
    exit /b 1
)

for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
echo ✅ Node.js found: %NODE_VERSION%

echo.
echo 📂 Setting up project directories...

REM Backend Setup
echo.
echo 🔧 Setting up Backend...
cd backend

if exist "node_modules" (
    echo ✅ Backend dependencies already installed
) else (
    echo 📥 Installing backend dependencies...
    call npm install
)

if exist ".env" (
    echo ✅ Backend .env file exists
) else (
    echo 📝 Creating backend .env from template...
    copy .env.example .env
    echo ⚠️  Remember to update .env with your MongoDB URI and JWT secret!
)

cd ..

REM Frontend Setup
echo.
echo 🎨 Setting up Frontend...
cd frontend

if exist "node_modules" (
    echo ✅ Frontend dependencies already installed
) else (
    echo 📥 Installing frontend dependencies...
    call npm install
)

if exist ".env" (
    echo ✅ Frontend .env file exists
) else (
    echo 📝 Creating frontend .env from template...
    copy .env.example .env
)

cd ..

echo.
echo ✨ Setup Complete!
echo.
echo 📋 Next Steps:
echo.
echo 1. Update backend\.env with your MongoDB URI and JWT secret
echo 2. Start backend:   cd backend ^&^& npm run dev
echo 3. Start frontend:  cd frontend ^&^& npm run dev
echo 4. Open http://localhost:3000 in your browser
echo.
echo 📚 Documentation:
echo    - QUICKSTART.md - Quick start guide
echo    - README.md - Full documentation
echo    - DEPLOYMENT.md - Deployment guide
echo.
echo 🐳 Using Docker? Run: docker-compose up --build
echo.
