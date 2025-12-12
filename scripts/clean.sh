#!/bin/bash

# Baserow Development Clean Script
# WARNING: This will delete all data including databases and files!

set -e

echo "🗑️  WARNING: This will delete all Baserow data including databases and files!"
echo ""
read -p "Are you sure you want to continue? (yes/no): " -r
if [[ ! $REPLY =~ ^[Yy][Ee][Ss]$ ]]; then
    echo "❌ Cancelled"
    exit 1
fi

echo ""
echo "🧹 Stopping and removing containers..."
docker-compose down -v

echo "🗑️  Removing volumes..."
docker volume rm railway-baserow-template_baserow_data 2>/dev/null || true
docker volume rm railway-baserow-template_postgres_data 2>/dev/null || true
docker volume rm railway-baserow-template_redis_data 2>/dev/null || true

echo "🧹 Cleaning up unused Docker resources..."
docker system prune -af

echo ""
echo "✅ All Baserow data has been removed!"
echo ""
echo "🔁 To start fresh: ./scripts/start.sh"
echo ""