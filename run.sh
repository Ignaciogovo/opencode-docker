#!/bin/bash

docker run --rm -it \
  -v "$HOME/proyectos/opencode-docker/container-data:/home/ubuntu/.local" \
  -v "$HOME/proyectos/opencode-docker/container-data/config:/home/ubuntu/.config/opencode" \
  -v "$HOME/proyectos/opencode-docker/projects:/workspace" \
  -w /workspace \
  -e PATH="/home/ubuntu/.opencode/bin:${PATH}" \
  opencode-ai:latest \
