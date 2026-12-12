FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    # Build utils
    make \
    gcc \
    cmake \
    ninja-build \
    lld \
    clang \
    libcurl4t64 \
    libc6 \
    # AMD GPU drivers and Vulkan SDK utils
    mesa-vulkan-drivers \
    vulkan-tools \
    radeontop


# Common utils
RUN apt-get install -y \
    tar \
    gzip \
    curl \
    git \
    vim


# Install llama.cpp (prebuilt Vulkan binaries)
RUN mkdir -p /opt/llama \
    && curl -fL -o /tmp/llama.tar.gz \
	https://github.com/ggml-org/llama.cpp/releases/download/b13171/llama-b13171-bin-ubuntu-vulkan-x64.tar.gz \
    && tar xf /tmp/llama.tar.gz -C /opt/llama --strip-components=1 \
    && rm -f /tmp/llama.tar.gz

RUN ln -s /opt/llama/llama-* /usr/local/bin/

# Use only the Radeon GPU, not the llvmpipe CPU device
ENV GGML_VK_VISIBLE_DEVICES=0

ENTRYPOINT ["llama-server"]
