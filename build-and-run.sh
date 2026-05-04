#!/bin/bash

set -e

# Build the Docker image
echo "🔨 Building Docker image..."
docker build -t nginx-app:latest -f app/dockerfile ./app

# Run the container
echo "🚀 Starting container..."
docker run -d -p 8080:80 --name nginx-app-container nginx-app:latest

echo "✅ Container started successfully!"
echo "📍 Access your app at: http://localhost:8080"
echo ""
echo "To stop the container, run: docker stop nginx-app-container && docker rm nginx-app-container"
