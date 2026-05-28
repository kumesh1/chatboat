# Chatboat - Django + React + MySQL Docker Setup

A complete Docker setup for learning Django, React, and MySQL using Docker Desktop.

## 🚀 Quick Start with Docker Desktop

### Prerequisites
- ✅ Docker Desktop installed and running
- ✅ Docker Desktop is started (check the Docker icon in your menu bar)

**Important**: Make sure Docker Desktop is running before proceeding. You should see a Docker whale icon in your macOS menu bar.

### Step 1: Start All Services

Open your terminal in the project root directory (`/Users/karthiku/chatboat`) and run:

```bash
# For newer Docker Desktop (use space, not hyphen)
docker compose up --build

# OR if you have docker-compose installed separately (older method)
docker-compose up --build
```

**Note**: Modern Docker Desktop uses `docker compose` (with a space). If you get "command not found", try:
1. Make sure Docker Desktop is running (check menu bar)
2. Restart your terminal after starting Docker Desktop
3. Use `docker compose` instead of `docker-compose`

This will:
- Build the Django backend container
- Build the React frontend container  
- Pull and start the MySQL database container
- Start all three services

**First time will take a few minutes** as it downloads images and installs dependencies.

### Step 2: Run Django Migrations

Once containers are running (you'll see "Starting development server" messages), open a **new terminal** and run:

```bash
docker compose exec backend python manage.py migrate
```

### Step 3: Create Django Admin User (Optional)

```bash
docker compose exec backend python manage.py createsuperuser
```

Follow the prompts to create an admin account.

## 🌐 Access Your Application

- **React Frontend**: http://localhost:3000
- **Django Backend API**: http://localhost:8000
- **Django Admin Panel**: http://localhost:8000/admin
- **MySQL Database**: localhost:3307 (host port, container uses 3306 internally)

## 📁 Project Structure

```
chatboat/
├── docker-compose.yml          # Main Docker orchestration file
├── .env                        # Environment variables
├── backend/
│   ├── dockerfile              # Django container config
│   ├── manage.py               # Django management script
│   ├── requirements.txt        # Python dependencies
│   └── chatboat/              # Django project
│       ├── settings.py         # Django settings (MySQL configured)
│       ├── urls.py             # URL routing
│       ├── wsgi.py             # WSGI config
│       └── asgi.py             # ASGI config
└── frontend/
    ├── dockerfile              # React container config
    ├── package.json            # Node dependencies
    ├── public/
    │   └── index.html          # HTML template
    └── src/
        ├── App.js              # Main React component
        ├── App.css             # Styles
        ├── index.js            # React entry point
        └── index.css           # Global styles
```

## 🛠️ Useful Docker Desktop Commands

### View Running Containers
```bash
docker compose ps
```

### View Logs
```bash
# All services
docker compose logs -f

# Specific service
docker compose logs -f backend
docker compose logs -f frontend
docker compose logs -f db
```

### Stop Services
```bash
docker compose stop
```

### Stop and Remove Containers
```bash
docker compose down
```

### Stop, Remove Containers AND Volumes (⚠️ deletes database)
```bash
docker compose down -v
```

### Rebuild After Changes
```bash
docker compose up --build
```

### Execute Commands in Containers
```bash
# Django shell
docker compose exec backend python manage.py shell

# Create Django app
docker compose exec backend python manage.py startapp myapp

# Access MySQL
docker compose exec db mysql -u chatboat_user -p chatboat_db
# Password: chatboat_password
# Or connect from host: mysql -h localhost -P 3307 -u chatboat_user -p

# Install npm package in React
docker compose exec frontend npm install <package-name>
```

## 🔧 Troubleshooting

### Docker Command Not Found
If you see `command not found: docker-compose` or `command not found: docker`:

1. **Start Docker Desktop**:
   - Open Applications folder
   - Double-click Docker.app to start it
   - Wait for Docker Desktop to fully start (whale icon appears in menu bar)

2. **Restart your terminal** after starting Docker Desktop

3. **Use the correct command**:
   - Try `docker compose` (space) instead of `docker-compose` (hyphen)
   - Verify Docker is working: `docker --version`

4. **If still not working**:
   - Check Docker Desktop → Settings → General → "Use Docker Compose V2" is enabled
   - Or install docker-compose separately: `brew install docker-compose`

### Port Already in Use
If you get "port already in use" errors:
- Check Docker Desktop → Containers tab to see what's running
- Stop conflicting containers or change ports in `docker-compose.yml`

### MySQL Connection Errors
- Wait 10-15 seconds after starting containers for MySQL to fully initialize
- Check MySQL logs: `docker compose logs db`

### Frontend Can't Connect to Backend
- Make sure backend container is running: `docker compose ps`
- Check backend logs: `docker compose logs backend`
- Verify CORS settings in `backend/chatboat/settings.py`

### Rebuild Everything Fresh
```bash
docker compose down -v
docker compose up --build
```

## 📚 Learning Resources

- **Django**: https://docs.djangoproject.com/
- **React**: https://react.dev/
- **Docker Compose**: https://docs.docker.com/compose/
- **MySQL**: https://dev.mysql.com/doc/

## 🎯 Next Steps

1. Create a Django model in a new app
2. Create REST API endpoints using Django REST Framework
3. Connect React frontend to Django API
4. Build your learning project!

Happy coding! 🚀
