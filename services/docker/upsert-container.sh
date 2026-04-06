#!/usr/bin/env bash

set -e

if [ "$#" -lt 3 ]; then
    echo "Usage: $0 <project_dir> <container_name> <container_port>" >&2
    exit 1
fi

PROJECT_DIR="$1"
CONTAINER_NAME="$2"
CONTAINER_PORT="$3"

cd "$PROJECT_DIR"
git pull

docker build -f docker/Dockerfile -t "$CONTAINER_NAME:latest" .

docker container stop "$CONTAINER_NAME"
docker container remove "$CONTAINER_NAME"

docker run -d \
    --name "$CONTAINER_NAME" \
    --restart unless-stopped \
    --env-file .env \
    --add-host=host.docker.internal:host-gateway \
    -p "8000:$CONTAINER_PORT" \
    "$CONTAINER_NAME:latest"

docker image prune -f
