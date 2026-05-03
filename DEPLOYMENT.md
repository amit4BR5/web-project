# Deployment Guide - Railway

This guide walks you through deploying the Team Task Manager to Railway.

## Prerequisites

- Railway account (free at https://railway.app)
- GitHub account (for easy deployment)
- Git installed locally

## Step 1: Push Code to GitHub

1. Create a GitHub repository
2. Initialize git in project root:
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Team Task Manager"
   git remote add origin https://github.com/your-username/team-task-manager.git
   git push -u origin main
   ```

## Step 2: Deploy Backend on Railway

### 2.1 Create Backend Service

1. Go to https://railway.app
2. Click "New Project"
3. Select "Deploy from GitHub repo"
4. Connect your GitHub account
5. Select your repository
6. Choose "Dockerfile" as the build method
7. Set the "Dockerfile Path" to `backend/Dockerfile`

### 2.2 Configure Environment Variables

1. In Railway dashboard, go to your project
2. Click on the backend service
3. Go to "Variables" tab
4. Add the following variables:

```
PORT=5000
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/team-task-manager
JWT_SECRET=your_very_secure_random_string_here
JWT_EXPIRE=7d
NODE_ENV=production
```

### 2.3 Get Backend URL

1. In backend service, go to "Settings"
2. Find "Railway Provided Domain"
3. Copy the URL (e.g., `https://backend-production.railway.app`)
4. Note this for frontend deployment

## Step 3: Set Up MongoDB

### Option A: MongoDB Atlas (Recommended for production)

1. Create account at https://www.mongodb.com/cloud/atlas
2. Create a free cluster
3. Create a database user
4. Get connection string (looks like: `mongodb+srv://user:pass@cluster.mongodb.net/`)
5. Add `/team-task-manager` to the end
6. Update `MONGODB_URI` in Railway backend variables

### Option B: Railway MongoDB (Easier for testing)

1. In your Railway project, click "New Service"
2. Select "MongoDB"
3. In backend service variables, add the MongoDB connection string (Railway auto-generates it)

## Step 4: Deploy Frontend on Railway

### 4.1 Create Frontend Service

1. In Railway project, click "New Service"
2. Select "Deploy from GitHub repo"
3. Select your repository
4. Choose "Dockerfile" as build method
5. Set "Dockerfile Path" to `frontend/Dockerfile`

### 4.2 Configure Frontend Environment Variables

1. Go to frontend service → "Variables"
2. Add variable:

```
VITE_API_URL=https://your-backend-url.railway.app/api/v1
```

Replace `your-backend-url` with the actual backend Railway domain from Step 2.3

### 4.3 Deploy Frontend

1. Click "Deploy"
2. Wait for build to complete
3. Once deployed, go to "Settings" to find your frontend URL

## Step 5: Verify Deployment

1. Go to frontend URL in browser
2. Sign up with test account
3. Create a project
4. Create a task
5. Check dashboard stats

## Step 6: Custom Domain (Optional)

### Add Custom Domain

1. In Railway dashboard, click on frontend service
2. Go to "Settings" → "Domain"
3. Click "Add Domain"
4. Enter your domain (e.g., `app.example.com`)
5. Update DNS settings with Railway-provided CNAME
6. Wait 24 hours for DNS propagation

## Monitoring and Debugging

### View Logs

1. Select service (backend or frontend)
2. Click "Logs" tab
3. View real-time logs

### Common Issues

#### 502 Bad Gateway
- Backend might not be running
- Check logs for errors
- Verify environment variables are set

#### Connection Refused
- Backend URL might be wrong in frontend
- Verify VITE_API_URL is correct
- Test backend API directly

#### MongoDB Connection Failed
- Check MONGODB_URI is correct
- Verify database user credentials
- Ensure IP is whitelisted (Atlas)

#### Deployment Failed
- Check Dockerfile syntax
- Verify package.json has start script
- Review build logs in Railway

## Performance Optimization

### 1. Enable Caching
- Frontend: Build is already cached
- Backend: Use Redis for session caching

### 2. Database Optimization
- Add indexes to frequently queried fields
- Use MongoDB Atlas auto-scaling

### 3. Frontend Optimization
- Vite build creates optimized bundles
- Enable gzip compression in Railway

## Environment-Specific Configuration

### Development
```
NODE_ENV=development
MONGODB_URI=mongodb://localhost:27017/team-task-manager
JWT_SECRET=dev-secret-key
```

### Production (Railway)
```
NODE_ENV=production
MONGODB_URI=mongodb+srv://user:pass@cluster...
JWT_SECRET=very-secure-production-secret-key
CORS_ORIGIN=https://your-frontend-domain
```

## Updating Deployment

1. Make code changes locally
2. Commit and push to GitHub:
   ```bash
   git add .
   git commit -m "Your message"
   git push origin main
   ```
3. Railway automatically redeploys on GitHub push
4. Check Railway logs to confirm deployment

## Cost Optimization

- Railway Free tier includes $5/month credit
- If exceeding, consider:
  - Serverless functions for tasks
  - Read replicas for database
  - Content delivery network (CDN)

## Backup and Recovery

### Database Backup

1. In MongoDB Atlas, go to "Backup"
2. Create manual backup
3. Download and store safely

### Code Backup

- GitHub automatically stores all versions
- Use GitHub releases for versioning

## Security Checklist

- ✅ JWT_SECRET is strong and unique
- ✅ MongoDB credentials are secure
- ✅ CORS origin is set to frontend domain
- ✅ HTTPS is enabled (automatic on Railway)
- ✅ Environment variables are not in code
- ✅ Sensitive data is not logged

## Support and Resources

- Railway Docs: https://docs.railway.app
- Express.js Guide: https://expressjs.com
- MongoDB Docs: https://docs.mongodb.com
- React Documentation: https://react.dev

---

**Deployment Date:** [Your deployment date]
**Backend URL:** [Your backend URL]
**Frontend URL:** [Your frontend URL]

