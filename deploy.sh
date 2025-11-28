#!/bin/bash

IMAGE="<your-dockerhub-username>/flask-devops:latest"
CONTAINER="flaskapp"

echo "Pulling latest image..."
docker pull $IMAGE

echo "Stopping old container..."
docker stop $CONTAINER 2>/dev/null || true
docker rm $CONTAINER 2>/dev/null || true

echo "Starting new container..."
docker run -d --name $CONTAINER -p 5000:5000 $IMAGE

echo "Deployment Completed Successfully!"
