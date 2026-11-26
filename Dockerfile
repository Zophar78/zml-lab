
FROM ubuntu:latest

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    ca-certificates \
    curl \
    git \
    build-essential \
    python3 \
    unzip \
    zip \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

ARG BAZELISK_VERSION=v1.30.0

RUN curl -kfsSL \
    https://github.com/bazelbuild/bazelisk/releases/download/${BAZELISK_VERSION}/bazelisk-linux-amd64 \
    -o /usr/local/bin/bazel \
    && chmod +x /usr/local/bin/bazel

WORKDIR /workspace/zml

CMD ["/bin/bash"]
