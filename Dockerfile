# docker build -t sandbox .
# docker run -itd --network none --name sandbox_ sandbox

FROM ubuntu:22.04
LABEL description="ldd"
LABEL mantainer="Levy Gabriel  <levygsg@outlook.com>"

# Install dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    lzop \
    u-boot-tools \
    net-tools \
    bison \
    flex \
    libssl-dev \
    libncurses5-dev \
    libncursesw5-dev \
    unzip \
    chrpath \
    xz-utils \
    minicom \
    wget \
    git-core \
    libgmp-dev \
    libmpc-dev \
    liblz4-tool \
    bc \
    xmlto \
    kmod \
    cpio \
    perl \
    tar \
    base-files \
    sudo

RUN apt-get clean -y && \
    apt-get autoremove --purge -y && \
    rm -rf /var/lib/apt/lists/*

ENV PATH="$PATH:/root/ldd/downloads/gcc-linaro-7.5.0-2019.12-x86_64_arm-linux-gnueabihf/bin"

CMD [ "/bin/bash" ]