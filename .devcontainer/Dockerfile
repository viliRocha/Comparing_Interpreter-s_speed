FROM ubuntu:24.04

RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
    sudo \
    curl \
    ca-certificates \
    git \
    gawk \
    hyperfine \
    nodejs \
    npm \
    python3 \
    ruby \
    default-jre \
    && apt-get clean -y && rm -rf /var/lib/apt/lists/*
