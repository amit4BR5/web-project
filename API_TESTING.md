# API Testing Guide

## Overview

This guide provides sample cURL commands and JSON examples for testing all API endpoints.

## Base URL

```
Development:  http://localhost:5000/api/v1
Production:   https://your-backend-url.railway.app/api/v1
```

---

## 1. Authentication Endpoints

### 1.1 Sign Up

**Request:**
```bash
curl -X POST http://localhost:5000/api/v1/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123"
  }'
```

**Response:**
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "role": "user"
  }
}
```

### 1.2 Login

**Request:**
```bash
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

**Response:**
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "role": "user"
  }
}
```

### 1.3 Get Current User

**Request:**
```bash
curl -X GET http://localhost:5000/api/v1/auth/me \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Response:**
```json
{
  "success": true,
  "user": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "role": "user",
    "createdAt": "2024-05-01T10:30:00.000Z",
    "updatedAt": "2024-05-01T10:30:00.000Z"
  }
}
```

---

## 2. Projects Endpoints

### 2.1 Get All Projects

**Request:**
```bash
curl -X GET http://localhost:5000/api/v1/projects \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Response:**
```json
{
  "success": true,
  "count": 2,
  "data": [
    {
      "_id": "507f1f77bcf86cd799439012",
      "name": "Website Redesign",
      "description": "Redesign company website",
      "owner": {
        "_id": "507f1f77bcf86cd799439011",
        "name": "John Doe",
        "email": "john@example.com"
      },
      "members": [],
      "status": "active",
      "createdAt": "2024-05-01T10:30:00.000Z",
      "updatedAt": "2024-05-01T10:30:00.000Z"
    }
  ]
}
```

### 2.2 Create Project

**Request:**
```bash
curl -X POST http://localhost:5000/api/v1/projects \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Mobile App",
    "description": "iOS and Android app development",
    "members": ["507f1f77bcf86cd799439013"]
  }'
```

**Response:**
```json
{
  "success": true,
  "data": {
    "_id": "507f1f77bcf86cd799439012",
    "name": "Mobile App",
    "description": "iOS and Android app development",
    "owner": { "name": "John Doe", "email": "john@example.com" },
    "members": [ { "name": "Jane Smith", "email": "jane@example.com" } ],
    "status": "active",
    "createdAt": "2024-05-01T10:30:00.000Z"
  }
}
```

### 2.3 Get Project Details

**Request:**
```bash
curl -X GET http://localhost:5000/api/v1/projects/507f1f77bcf86cd799439012 \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Response:**
```json
{
  "success": true,
  "data": {
    "_id": "507f1f77bcf86cd799439012",
    "name": "Mobile App",
    "description": "iOS and Android app development",
    "owner": { "name": "John Doe", "email": "john@example.com" },
    "members": [ { "name": "Jane Smith", "email": "jane@example.com" } ],
    "status": "active",
    "createdAt": "2024-05-01T10:30:00.000Z"
  }
}
```

### 2.4 Update Project

**Request:**
```bash
curl -X PUT http://localhost:5000/api/v1/projects/507f1f77bcf86cd799439012 \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Mobile App v2",
    "description": "Updated iOS and Android app",
    "status": "active"
  }'
```

**Response:**
```json
{
  "success": true,
  "data": {
    "_id": "507f1f77bcf86cd799439012",
    "name": "Mobile App v2",
    "description": "Updated iOS and Android app",
    "status": "active"
  }
}
```

### 2.5 Delete Project

**Request:**
```bash
curl -X DELETE http://localhost:5000/api/v1/projects/507f1f77bcf86cd799439012 \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Response:**
```json
{
  "success": true,
  "message": "Project deleted successfully"
}
```

---

## 3. Tasks Endpoints

### 3.1 Get All Tasks

**Request:**
```bash
curl -X GET http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Query Parameters:**
```
?projectId=507f1f77bcf86cd799439012  # Optional: filter by project
```

**Response:**
```json
{
  "success": true,
  "count": 3,
  "data": [
    {
      "_id": "507f1f77bcf86cd799439013",
      "title": "Design homepage",
      "description": "Create mockups for homepage",
      "status": "in-progress",
      "priority": "high",
      "project": { "name": "Website Redesign" },
      "assignedTo": { "name": "Jane Smith", "email": "jane@example.com" },
      "createdBy": { "name": "John Doe", "email": "john@example.com" },
      "dueDate": "2024-05-15T00:00:00.000Z",
      "createdAt": "2024-05-01T10:30:00.000Z"
    }
  ]
}
```

### 3.2 Create Task

**Request:**
```bash
curl -X POST http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Setup database",
    "description": "Configure MongoDB database",
    "status": "todo",
    "priority": "high",
    "dueDate": "2024-05-15T00:00:00.000Z",
    "projectId": "507f1f77bcf86cd799439012",
    "assignedTo": "507f1f77bcf86cd799439013"
  }'
```

**Response:**
```json
{
  "success": true,
  "data": {
    "_id": "507f1f77bcf86cd799439014",
    "title": "Setup database",
    "description": "Configure MongoDB database",
    "status": "todo",
    "priority": "high",
    "project": { "name": "Mobile App" },
    "assignedTo": { "name": "Jane Smith", "email": "jane@example.com" },
    "createdBy": { "name": "John Doe", "email": "john@example.com" },
    "dueDate": "2024-05-15T00:00:00.000Z",
    "createdAt": "2024-05-01T10:30:00.000Z"
  }
}
```

### 3.3 Update Task

**Request:**
```bash
curl -X PUT http://localhost:5000/api/v1/tasks/507f1f77bcf86cd799439014 \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "status": "in-progress",
    "priority": "high"
  }'
```

**Response:**
```json
{
  "success": true,
  "data": {
    "_id": "507f1f77bcf86cd799439014",
    "title": "Setup database",
    "status": "in-progress",
    "priority": "high"
  }
}
```

### 3.4 Delete Task

**Request:**
```bash
curl -X DELETE http://localhost:5000/api/v1/tasks/507f1f77bcf86cd799439014 \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Response:**
```json
{
  "success": true,
  "message": "Task deleted successfully"
}
```

---

## 4. Dashboard Endpoints

### 4.1 Get Dashboard Statistics

**Request:**
```bash
curl -X GET http://localhost:5000/api/v1/dashboard/stats \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

**Response:**
```json
{
  "success": true,
  "data": {
    "totalTasks": 15,
    "tasksByStatus": {
      "todo": 5,
      "in-progress": 7,
      "done": 3
    },
    "tasksPerUser": [
      {
        "userId": "507f1f77bcf86cd799439013",
        "userName": "Jane Smith",
        "count": 8
      },
      {
        "userId": "507f1f77bcf86cd799439014",
        "userName": "Bob Johnson",
        "count": 5
      }
    ],
    "overdueTasks": 2
  }
}
```

---

## Common Error Responses

### 400 Bad Request
```json
{
  "message": "Please provide all required fields"
}
```

### 401 Unauthorized
```json
{
  "message": "Not authorized to access this route"
}
```

### 403 Forbidden
```json
{
  "message": "User role is not authorized to access this route"
}
```

### 404 Not Found
```json
{
  "message": "Project not found"
}
```

### 500 Internal Server Error
```json
{
  "message": "Internal Server Error"
}
```

---

## Testing Workflow

### Step 1: Sign Up
```bash
# Get JWT token
curl -X POST http://localhost:5000/api/v1/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "password123"
  }'
```
Save the `token` from response.

### Step 2: Create Project
```bash
# Use token from Step 1
curl -X POST http://localhost:5000/api/v1/projects \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Project",
    "description": "Testing API"
  }'
```
Save the `_id` from response.

### Step 3: Create Task
```bash
# Use project _id from Step 2
curl -X POST http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test Task",
    "description": "Testing task creation",
    "projectId": "PROJECT_ID_FROM_STEP_2"
  }'
```

### Step 4: Get Dashboard Stats
```bash
curl -X GET http://localhost:5000/api/v1/dashboard/stats \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

## Using Postman

1. **Create Collection:** Team Task Manager
2. **Add Environment Variables:**
   - `base_url`: http://localhost:5000/api/v1
   - `token`: (leave empty, will fill after login)

3. **Add Requests:**
   - Auth/Signup
   - Auth/Login
   - Projects/GetAll
   - Projects/Create
   - Tasks/GetAll
   - Tasks/Create
   - Dashboard/Stats

4. **Set Pre-request Script for Auth:**
   ```javascript
   // After login, save token:
   pm.environment.set("token", pm.response.json().token);
   ```

---

## Troubleshooting

### "Not authorized to access this route"
- Check JWT token is valid
- Ensure token is passed in Authorization header
- Re-login to get new token

### "CORS error"
- Backend CORS is enabled for all origins
- Check backend is running
- Verify API URL is correct

### "Project not found"
- Verify project ID is correct
- Ensure you're the owner or member
- Check project exists in database

---

## Performance Tips

1. Use `?projectId=id` to filter tasks by project
2. Cache JWT tokens in testing tools
3. Reuse tokens across multiple requests
4. Use batch operations when possible

---

**Happy testing! 🧪**
