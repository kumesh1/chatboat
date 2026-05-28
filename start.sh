#!/bin/bash
# Quick start script for chatboat project
# This script sets up Docker PATH and starts the containers

echo "🚀 Starting Chatboat (Django + React + MySQL)..."
echo ""

# Add Docker to PATH
export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo "❌ Docker not found!"
    echo "Please:"
    echo "1. Start Docker Desktop (check menu bar for Docker icon)"
    echo "2. Wait for it to fully start"
    echo "3. Run this script again"
    exit 1
fi

# Check if Docker Desktop is running
if ! docker info &> /dev/null; then
    echo "❌ Docker Desktop is not running!"
    echo "Please start Docker Desktop and try again."
    exit 1
fi

echo "✅ Docker is ready"
echo ""

# Navigate to project directory
cd "$(dirname "$0")"

# Start containers
echo "📦 Starting containers..."
docker compose up --build
