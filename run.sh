#!/usr/bin/env bash

set -e

IMAGE_NAME=android-cuttlefish-dev

mkdir -p ${HOME}/android

EXTRA_ARGS=""

if [ -f "${HOME}/.gitconfig" ]; then
    EXTRA_ARGS="${EXTRA_ARGS} -v ${HOME}/.gitconfig:/home/$(whoami)/.gitconfig:ro"
fi

docker run \
    --rm \
    -it \
    --name cuttlefish-dev \
    --hostname cuttlefish-dev \
    --privileged \
    --device=/dev/kvm \
    --network host \
    --security-opt seccomp=unconfined \
    --cap-add SYS_ADMIN \
    -v ${HOME}/aosp:/home/$(whoami)/aosp \
    -w /home/$(whoami)/aosp \
    ${EXTRA_ARGS} \
    ${IMAGE_NAME}:latest