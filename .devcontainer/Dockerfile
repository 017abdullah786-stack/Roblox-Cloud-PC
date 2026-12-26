FROM mcr.microsoft.com/devcontainers/base:ubuntu

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-terminal \
    xvfb \
    dbus-x11 \
    x11vnc \
    novnc \
    websockify \
    mesa-utils \
    libgl1-mesa-dri \
    libglx-mesa0 \
    curl \
    wget \
    git \
    ca-certificates \
    procps \
    openssh-server \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 6080
