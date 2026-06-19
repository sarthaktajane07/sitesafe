#!/bin/bash
echo "Starting SiteSafe deployment..."

cd /home/ubuntu/sitesafe

echo "Stopping old containers..."
sudo docker-compose down

echo "Building new image..."
sudo docker-compose up -d --build

echo "Checking container status..."
sudo docker-compose ps

echo "Deployment complete!"
