#!/bin/bash
# Helper script to run Docker commands with PATH set

# Add Docker to PATH
export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo "❌ Docker not found. Please start Docker Desktop first."
    exit 1
fi

# Run the command passed as arguments
exec "$@"
