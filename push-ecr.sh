#!/bin/sh
export DOCKER_HOST=unix://$HOME/.docker/run/docker.sock
ECR=579888123108.dkr.ecr.us-east-1.amazonaws.com

docker buildx build \
  --builder multiarch \
  --platform linux/amd64,linux/arm64 \
  --build-arg VERSION=1.0.0 \
  --build-arg GIT_SHA=982325e \
  --build-arg BUILD_DATE=2026-10-23T03:00:00Z \
  -f Dockerfile.web \
  -t $ECR/africair-web:1.0.0 \
  -t $ECR/africair-web:982325e \
  --push \
  . && echo "web pushed" || echo "web FAILED"

docker buildx build \
  --builder multiarch \
  --platform linux/amd64,linux/arm64 \
  --build-arg VERSION=1.0.0 \
  --build-arg GIT_SHA=982325e \
  --build-arg BUILD_DATE=2026-10-23T03:00:00Z \
  -f Dockerfile.api \
  -t $ECR/africair-api:1.0.0 \
  -t $ECR/africair-api:982325e \
  --push \
  . && echo "api pushed" || echo "api FAILED"
