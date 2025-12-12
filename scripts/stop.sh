#!/bin/bash

# Baserow Development Stop Script

set -e

echo "🛑 Stopping Baserow development environment..."

# Check if containers are running
if ! docker-compose ps | grep -q "Up"; then
    echo "ℹ️  No containers are currently running"
    exit 0
fi

echo "📊 Stopping containers..."
docker-compose down

echo "🧹 Cleaning up unused Docker resources..."
docker system prune -f

echo ""
echo "✅ Baserow development environment stopped!"
echo ""
echo "🔁 To start again: ./scripts/start.sh"
echo "🗑️  To remove all data: ./scripts/clean.sh"
echo ""