#!/bin/bash

# Team Task Manager - Setup Script
# This script automates the initial setup for local development

echo "🚀 Team Task Manager - Setup Script"
echo "===================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js from https://nodejs.org"
    exit 1
fi

echo "✅ Node.js found: $(node -v)"

# Check if Docker is installed (optional)
if ! command -v docker &> /dev/null; then
    echo "⚠️  Docker not found. You can still use local MongoDB setup."
else
    echo "✅ Docker found: $(docker -v)"
fi

echo ""
echo "📂 Setting up project directories..."

# Backend Setup
echo ""
echo "🔧 Setting up Backend..."
cd backend

# Check if node_modules exists
if [ -d "node_modules" ]; then
    echo "✅ Backend dependencies already installed"
else
    echo "📥 Installing backend dependencies..."
    npm install
fi

# Check if .env exists
if [ -f ".env" ]; then
    echo "✅ Backend .env file exists"
else
    echo "📝 Creating backend .env from template..."
    cp .env.example .env
    echo "⚠️  Remember to update .env with your MongoDB URI and JWT secret!"
fi

cd ..

# Frontend Setup
echo ""
echo "🎨 Setting up Frontend..."
cd frontend

# Check if node_modules exists
if [ -d "node_modules" ]; then
    echo "✅ Frontend dependencies already installed"
else
    echo "📥 Installing frontend dependencies..."
    npm install
fi

# Check if .env exists
if [ -f ".env" ]; then
    echo "✅ Frontend .env file exists"
else
    echo "📝 Creating frontend .env from template..."
    cp .env.example .env
fi

cd ..

echo ""
echo "✨ Setup Complete!"
echo ""
echo "📋 Next Steps:"
echo ""
echo "1. Update backend/.env with your MongoDB URI and JWT secret"
echo "2. Start backend:   cd backend && npm run dev"
echo "3. Start frontend:  cd frontend && npm run dev"
echo "4. Open http://localhost:3000 in your browser"
echo ""
echo "📚 Documentation:"
echo "   - QUICKSTART.md - Quick start guide"
echo "   - README.md - Full documentation"
echo "   - DEPLOYMENT.md - Deployment guide"
echo ""
echo "🐳 Using Docker? Run: docker-compose up --build"
echo ""
