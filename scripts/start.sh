#!/bin/bash

# Baserow Development Startup Script

set -e

echo "🚀 Starting Baserow development environment..."

# Check if .env file exists
if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "⚠️  Please edit .env file with your secure passwords before running again!"
    exit 1
fi

# Load environment variables
source .env

# Generate secure secrets if they're the default values
if [ "$BASEROW_SECRET_KEY" = "your-secret-key-here-please-change-this-in-production" ]; then
    echo "🔑 Generating secure secret key..."
    export BASEROW_SECRET_KEY=$(openssl rand -base64 64)
    sed -i "s/your-secret-key-here-please-change-this-in-production/$BASEROW_SECRET_KEY/" .env
fi

if [ "$BASEROW_DATABASE_PASSWORD" = "your-secure-database-password-here" ]; then
    echo "🔑 Generating secure database password..."
    export BASEROW_DATABASE_PASSWORD=$(openssl rand -base64 32)
    sed -i "s/your-secure-database-password-here/$BASEROW_DATABASE_PASSWORD/" .env
fi

if [ "$BASEROW_REDIS_PASSWORD" = "your-secure-redis-password-here" ]; then
    echo "🔑 Generating secure Redis password..."
    export BASEROW_REDIS_PASSWORD=$(openssl rand -base64 32)
    sed -i "s/your-secure-redis-password-here/$BASEROW_REDIS_PASSWORD/" .env
fi

echo "🐳 Starting Docker Compose..."
docker-compose up -d

echo "⏳ Waiting for Baserow to be ready..."
echo "This may take 2-3 minutes on first start..."

# Wait for baserow to be healthy
until docker-compose exec -T baserow curl -f http://localhost/api/_health/ > /dev/null 2>&1; do
    echo "⏳ Still waiting for Baserow to start..."
    sleep 10
done

echo ""
echo "✅ Baserow is ready!"
echo ""
echo "🌐 Access Baserow at: http://localhost:8080"
echo "📊 View logs: docker-compose logs -f baserow"
echo "🛑 Stop environment: docker-compose down"
echo "🗑️  Remove volumes: docker-compose down -v"
echo ""
echo "💡 First time users:"
echo "   1. Open http://localhost:8080 in your browser"
echo "   2. Create your admin account"
echo "   3. Start building your first database!"
echo ""