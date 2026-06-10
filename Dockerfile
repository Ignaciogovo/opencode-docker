# Dockerfile para OpenCode AI
FROM ubuntu:latest

ENV DEBIAN_FRONTEND=noninteractive

# Instalar dependencias
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    git \
    openssh-client \
    sudo \
    unzip \
    tar \
    gzip \
    jq \
 && rm -rf /var/lib/apt/lists/*

# Crear usuario sin root si no existe
RUN id -u ubuntu &>/dev/null || useradd -m -s /bin/bash ubuntu \
 && echo "ubuntu ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/ubuntu \
 && chmod 0440 /etc/sudoers.d/ubuntu

USER ubuntu
WORKDIR /home/ubuntu

# Preparar la configuración de SSH y known_hosts para git
RUN mkdir -p /home/ubuntu/.ssh \
 && touch /home/ubuntu/.ssh/known_hosts \
 && ssh-keyscan -T 5 github.com 2>/dev/null >> /home/ubuntu/.ssh/known_hosts || true

# Instalar OpenCode AI
RUN curl -fsSL https://opencode.ai/install -o install.sh \
 && bash install.sh || true
# Añadir el binario de OpenCode AI a PATH
ENV PATH="/home/ubuntu/.opencode/bin:${PATH}"
