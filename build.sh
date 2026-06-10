#!/bin/bash
set -e

# Construir la imagen de Docker de OpenCode AI
docker build -t opencode-ai:latest .
