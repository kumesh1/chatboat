#!/bin/bash
# Setup script to add Docker to PATH

# Add Docker to PATH in .zshrc if not already present
if ! grep -q "Docker.app/Contents/Resources/bin" ~/.zshrc 2>/dev/null; then
    echo '' >> ~/.zshrc
    echo '# Docker Desktop PATH' >> ~/.zshrc
    echo 'export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"' >> ~/.zshrc
    echo "✅ Added Docker to PATH in ~/.zshrc"
else
    echo "✅ Docker already in PATH"
fi

# Also add to current session
export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

echo "✅ Docker is now available in this terminal session"
echo "✅ For new terminals, restart or run: source ~/.zshrc"
echo ""
echo "Testing Docker..."
docker --version
docker compose version
