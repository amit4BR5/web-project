# Team Task Manager

A modern, full-stack team collaboration application for managing projects and tasks. Built with React, Node.js/Express, and MongoDB with a focus on simplicity and scalability.

## ✨ Features

- 👤 **User Authentication** - JWT-based login/signup with secure password hashing
- 📊 **Dashboard** - Real-time statistics on tasks, projects, and team workload
- 📁 **Projects** - Create and manage projects with team members
- ✅ **Tasks** - Create, update, and track tasks with priorities and status
- 👥 **Team Collaboration** - Assign tasks to team members
- 🔐 **Protected Routes** - Role-based access control
- 📱 **Responsive Design** - Works seamlessly on desktop and mobile

## 🏗️ Tech Stack

### Frontend
- **React 18** - UI library
- **Vite** - Fast build tool
- **Tailwind CSS** - Utility-first CSS framework
- **TanStack Query** - Server state management
- **Zustand** - Client state management
- **Axios** - HTTP client
- **React Router** - Client-side routing

### Backend
- **Node.js** - JavaScript runtime
- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM for MongoDB
- **JWT** - Authentication
- **bcryptjs** - Password hashing

## 📁 Project Structure

```
ethra project/
├── backend/
│   ├── src/
│   │   ├── models/
│   │   │   ├── User.js
│   │   │   ├── Project.js
│   │   │   └── Task.js
│   │   ├── controllers/
│   │   │   ├── authController.js
│   │   │   ├── projectController.js
│   │   │   ├── taskController.js
│   │   │   └── dashboardController.js
│   │   ├── routes/
│   │   │   ├── auth.js
│   │   │   ├── projects.js
│   │   │   ├── tasks.js
│   │   │   └── dashboard.js
│   │   ├── middlewares/
│   │   │   ├── auth.js
│   │   │   └── errorHandler.js
│   │   ├── utils/
│   │   │   └── jwt.js
│   │   └── server.js
│   ├── .env.example
│   ├── .gitignore
│   └── package.json
│
└── frontend/
    ├── src/
    │   ├── components/
    │   │   ├── common.jsx
    │   │   ├── ProtectedRoute.jsx
    │   │   └── Layout.jsx
    │   ├── features/
    │   │   ├── projects/
    │   │   │   ├── components/
    │   │   │   └── hooks/
    │   │   │       └── useProjects.js
    │   │   └── tasks/
    │   │       ├── components/
    │   │       └── hooks/
    │   │           ├── useTasks.js
    │   │           └── useDashboard.js
    │   ├── pages/
    │   │   ├── LoginPage.jsx
    │   │   ├── SignupPage.jsx
    │   │   ├── DashboardPage.jsx
    │   │   ├── ProjectsPage.jsx
    │   │   └── TasksPage.jsx
    │   ├── services/
    │   │   ├── api.js
    │   │   └── queries.js
    │   ├── store/
    │   │   └── authStore.js
    │   ├── utils/
    │   ├── App.jsx
    │   ├── main.jsx
    │   └── index.css
    ├── index.html
    ├── vite.config.js
    ├── tailwind.config.js
    ├── postcss.config.js
    ├── .env.example
    ├── .gitignore
    └── package.json
```

## 🚀 Getting Started

### Prerequisites
- Node.js (v16 or higher)
- npm or yarn
- MongoDB (local or MongoDB Atlas)

### Backend Setup

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Create .env file**
   ```bash
   cp .env.example .env
   ```

4. **Configure environment variables**
   ```
   PORT=5000
   MONGODB_URI=mongodb://localhost:27017/team-task-manager
   JWT_SECRET=your_secure_jwt_secret_key
   JWT_EXPIRE=7d
   NODE_ENV=development
   ```

5. **Start the server**
   ```bash
   npm run dev
   ```

   The backend will run on `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Create .env file**
   ```bash
   cp .env.example .env
   ```

4. **Configure environment variables**
   ```
   VITE_API_URL=http://localhost:5000/api/v1
   ```

5. **Start the development server**
   ```bash
   npm run dev
   ```

   The frontend will run on `http://localhost:3000`

## 📚 API Documentation

### Authentication Endpoints
- `POST /api/v1/auth/signup` - Register new user
- `POST /api/v1/auth/login` - Login user
- `GET /api/v1/auth/me` - Get current user (requires auth)

### Projects Endpoints
- `GET /api/v1/projects` - Get all user projects
- `GET /api/v1/projects/:id` - Get project details
- `POST /api/v1/projects` - Create new project
- `PUT /api/v1/projects/:id` - Update project
- `DELETE /api/v1/projects/:id` - Delete project

### Tasks Endpoints
- `GET /api/v1/tasks` - Get all tasks
- `GET /api/v1/tasks?projectId=:id` - Get project tasks
- `GET /api/v1/tasks/:id` - Get task details
- `POST /api/v1/tasks` - Create new task
- `PUT /api/v1/tasks/:id` - Update task
- `DELETE /api/v1/tasks/:id` - Delete task

### Dashboard Endpoints
- `GET /api/v1/dashboard/stats` - Get dashboard statistics

## 🔐 Authentication

The application uses JWT (JSON Web Tokens) for authentication. 

**How it works:**
1. User signs up or logs in
2. Server returns JWT token
3. Token is stored in localStorage
4. Every API request includes the token in Authorization header
5. Server validates token and returns 401 if invalid

## 🔄 State Management

### React Query (Server State)
Handles all server-side data fetching and caching:
- Tasks and projects queries
- Automatic cache invalidation after mutations
- Error handling and retry logic

### Zustand (Client State)
Stores user-specific information:
- Authentication status
- Current user info
- JWT token
- UI state

## 🚀 Deployment

### Deploy to Railway

1. **Create Railway account** - https://railway.app

2. **Install Railway CLI**
   ```bash
   npm i -g @railway/cli
   ```

3. **Login to Railway**
   ```bash
   railway login
   ```

4. **Deploy Backend**
   ```bash
   cd backend
   railway init
   railway up
   ```

5. **Deploy Frontend**
   ```bash
   cd frontend
   railway init
   railway up
   ```

6. **Set Environment Variables**
   - In Railway dashboard, set environment variables for both services
   - Update frontend API URL to deployed backend URL

### Environment Variables for Production

**Backend (.env)**
```
PORT=5000
MONGODB_URI=your_mongodb_atlas_uri
JWT_SECRET=your_production_jwt_secret
JWT_EXPIRE=7d
NODE_ENV=production
```

**Frontend (.env.production)**
```
VITE_API_URL=https://your-backend-url.railway.app/api/v1
```

## 📝 Development Guidelines

### Code Organization

- **Feature-based structure** - Related components, hooks, and logic are grouped by feature
- **No Redux** - Uses Zustand for simpler state management
- **No useEffect for API calls** - React Query handles all data fetching
- **Reusable components** - Common UI components in `/components` folder

### Best Practices

1. **Use custom hooks** for data fetching
2. **Invalidate queries** after mutations for fresh data
3. **Handle loading and error states** in UI
4. **Validate data** on both client and server
5. **Keep components simple** and focused on rendering

## 🧪 Testing

Currently no automated tests configured. To add tests:

```bash
npm install --save-dev vitest @testing-library/react @testing-library/jest-dom
```

## 🐛 Troubleshooting

### CORS Issues
- Ensure backend has CORS enabled
- Check that frontend API URL matches backend URL

### MongoDB Connection Failed
- Verify MongoDB URI in .env
- Check MongoDB service is running
- For MongoDB Atlas, ensure IP is whitelisted

### JWT Token Issues
- Verify JWT_SECRET is set
- Check token is being sent in Authorization header
- Clear localStorage and re-login

## 📖 Additional Resources

- [React Documentation](https://react.dev)
- [Express.js Guide](https://expressjs.com)
- [MongoDB Documentation](https://docs.mongodb.com)
- [TanStack Query Docs](https://tanstack.com/query/latest)
- [Zustand Documentation](https://github.com/pmndrs/zustand)

## 📄 License

MIT License - feel free to use this project for personal or commercial purposes.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a pull request.

---

**Made with ❤️ for team collaboration**
"# web-project" 
