FROM debian:bullseye

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential \
    clang \
    python3 \
    python3-pip \
    curl \
    git \
    valgrind \
    make \
    vim \
    unzip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN pip3 install norminette

WORKDIR /workspace

ENV PATH="/workspace:${PATH}"
