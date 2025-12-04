FROM debian:bullseye

ENV DEBIAN_FRONTEND=noninteractive

# Dependencias esenciales
RUN apt-get update && apt-get install -y \
    build-essential \
    clang \
    python3 \
    python3-pip \
    python3-venv \
    curl \
    git \
    valgrind \
    make \
    vim \
    unzip \
    libbsd-dev \
    lsb-release \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Norminette
RUN pip3 install norminette

# Workspace
WORKDIR /workspace
ENV PATH="/workspace:${PATH}"
