#!/usr/bin/env bash

set -e

IMAGE_NAME=android-cuttlefish-dev

USERNAME=$(id -un)
UID_HOST=$(id -u)
GID_HOST=$(id -g)

echo "Building image..."
echo "User      : ${USERNAME}"
echo "UID       : ${UID_HOST}"
echo "GID       : ${GID_HOST}"

# Create builder if needed
if ! docker buildx inspect cuttlefish-builder >/dev/null 2>&1; then
    docker buildx create \
        --name cuttlefish-builder \
        --driver docker-container \
        --use
fi

docker buildx use cuttlefish-builder
docker buildx inspect --bootstrap

BUILD_ARGS=(
    --load
    --platform linux/amd64
    --build-arg USERNAME=${USERNAME}
    --build-arg UID=${UID_HOST}
    --build-arg GID=${GID_HOST}
    -t ${IMAGE_NAME}:latest
)

if [[ "$1" == "c" ]]; then
    echo
    echo "Performing CLEAN build (--no-cache)"
    echo
    BUILD_ARGS+=(--no-cache)
else
    echo
    echo "Performing incremental build (cache enabled)"
    echo
fi

docker buildx build \
    "${BUILD_ARGS[@]}" \
    .

echo
echo "Build complete."
echo
echo "Image:"
echo "  ${IMAGE_NAME}:latest"