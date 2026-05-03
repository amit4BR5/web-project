# Quick Start Guide

## Option 1: Using Docker Compose (Recommended)

### Prerequisites
- Docker and Docker Compose installed

### Steps

1. **Build and start all services**
   ```bash
   docker-compose up --build
   ```

2. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000
   - MongoDB: mongodb://admin:password@localhost:27017

3. **Stop services**
   ```bash
   docker-compose down
   ```

---

## Option 2: Local Development Setup

### Prerequisites
- Node.js v16+
- MongoDB running locally

### Backend

```bash
# Navigate to backend
cd backend

# Install dependencies
npm install

# Create .env file
cp .env.example .env

# Edit .env with your MongoDB URI
# MONGODB_URI=mongodb://localhost:27017/team-task-manager
# JWT_SECRET=your_secret_key_here

# Start server
npm run dev
```

### Frontend (in another terminal)

```bash
# Navigate to frontend
cd frontend

# Install dependencies
npm install

# Create .env file
cp .env.example .env

# Start development server
npm run dev
```

---

## Testing the Application

### Create an Account
1. Go to http://localhost:3000
2. Click "Sign up"
3. Enter name, email, and password
4. Click "Create Account"

### Create a Project
1. Go to "Projects" page
2. Click "+ New Project"
3. Enter project name and description
4. Click "Create"

### Create a Task
1. Go to "Tasks" page
2. Click "+ New Task"
3. Enter task title, description, and priority
4. Click "Create"

### View Dashboard
1. Go to "Dashboard" to see:
   - Total tasks
   - Tasks by status
   - Tasks per user
   - Overdue tasks

---

## Troubleshooting

### MongoDB Connection Error
- Ensure MongoDB is running: `mongod`
- Check MONGODB_URI in .env
- For remote MongoDB, verify IP whitelist

### Port Already in Use
- Change PORT in .env for backend
- Change port in vite.config.js for frontend

### CORS Error
- Backend CORS is configured for all origins in development
- For production, set specific origin in backend

### Token/Auth Issues
- Clear browser localStorage: `localStorage.clear()`
- Sign up/login again
- Verify JWT_SECRET is the same on backend

---

## Development Tips

### Hot Reload
- Backend: Uses `--watch` flag in dev mode
- Frontend: Hot Module Replacement (HMR) enabled by default

### Database
- MongoDB is containerized in docker-compose
- Data persists in `mongodb_data` volume
- Connect to MongoDB Shell: `mongosh mongodb://admin:password@localhost:27017`

### API Testing
- Use Postman or REST Client
- All protected endpoints require Bearer token
- Example: `Authorization: Bearer <your_jwt_token>`

---

## Next Steps

- Add more features (notifications, file uploads, etc.)
- Set up testing (Vitest, Jest)
- Configure CI/CD pipeline
- Deploy to production
- Add analytics and monitoring

