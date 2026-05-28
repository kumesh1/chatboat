# Docker Setup Summary

## ✅ Your Current Docker Projects

### 1. **Mediloan Project** (Running)
- **Location**: `/Users/karthiku/mediloan/`
- **Ports**:
  - Frontend: `localhost:20080`
  - Backend: `localhost:21080`
  - MySQL: `localhost:3306`
- **Status**: ✅ Currently running

### 2. **Chatboat Project** (This Project - Learning Django + React)
- **Location**: `/Users/karthiku/chatboat/`
- **Ports**:
  - Frontend: `localhost:3000` ✅ No conflict
  - Backend: `localhost:8000` ✅ No conflict
  - MySQL: `localhost:3307` ✅ No conflict (mediloan uses 3306)
- **Status**: Ready to start

## 🚀 Quick Start Options

### Option 1: Use the Start Script (Easiest)
```bash
cd /Users/karthiku/chatboat
./start.sh
```

This script automatically:
- Sets up Docker PATH
- Checks if Docker Desktop is running
- Starts all containers

### Option 2: Manual Start (After fixing PATH)

**First, add Docker to PATH in your current terminal:**
```bash
export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"
```

**Then start containers:**
```bash
cd /Users/karthiku/chatboat
docker compose up --build
```

### Option 3: Permanent Fix

Add this to your `~/.zshrc` file:
```bash
# Docker Desktop PATH
export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"
```

Then restart your terminal or run:
```bash
source ~/.zshrc
```

## 📊 Port Comparison

| Service | Mediloan | Chatboat | Conflict? |
|---------|----------|----------|-----------|
| Frontend | 20080 | 3000 | ❌ No |
| Backend | 21080 | 8000 | ❌ No |
| MySQL | 3306 | 3307 | ❌ No |

**Both projects can run simultaneously!** 🎉

## 🔍 Understanding Your Existing Mediloan Setup

Your `mediloan/docker-compose.yml` shows:
- **Frontend & Backend**: PHP-based (using Composer, Yii2 framework)
- **MySQL**: Version 5.7
- **Volumes**: Mounts source code for development

## 🆕 Your New Chatboat Setup

Your `chatboat/docker-compose.yml` includes:
- **Frontend**: React (Node.js)
- **Backend**: Django (Python)
- **MySQL**: Version 8.0
- **Features**: 
  - Health checks for MySQL
  - Environment variables from `.env` file
  - Separate Docker network
  - Volume persistence for database

## 🛠️ Useful Commands

### Check Running Containers
```bash
docker ps
```

### View All Containers (Running + Stopped)
```bash
docker ps -a
```

### Stop Chatboat Containers
```bash
cd /Users/karthiku/chatboat
docker compose down
```

### Stop Mediloan Containers
```bash
cd /Users/karthiku/mediloan
docker compose down
```

### View Logs
```bash
# Chatboat logs
cd /Users/karthiku/chatboat
docker compose logs -f

# Mediloan logs  
cd /Users/karthiku/mediloan
docker compose logs -f
```

## 🎯 Next Steps for Chatboat

1. **Start the containers**:
   ```bash
   ./start.sh
   ```

2. **Run Django migrations** (in a new terminal):
   ```bash
   export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"
   cd /Users/karthiku/chatboat
   docker compose exec backend python manage.py migrate
   ```

3. **Create admin user**:
   ```bash
   docker compose exec backend python manage.py createsuperuser
   ```

4. **Access your app**:
   - React: http://localhost:3000
   - Django API: http://localhost:8000
   - Django Admin: http://localhost:8000/admin

## 💡 Tips

- Both projects use separate Docker networks, so they won't interfere
- Each project has its own MySQL database
- You can run both projects at the same time without conflicts
- Use Docker Desktop GUI to monitor all containers easily
