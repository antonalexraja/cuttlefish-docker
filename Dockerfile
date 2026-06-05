FROM ubuntu:24.04

ARG USERNAME=anton
ARG UID=1000
ARG GID=1000

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    sudo \
    git \
    curl \
    wget \
    unzip \
    zip \
    rsync \
    vim \
    nano \
    tmux \
    screen \
    python3 \
    python3-pip \
    python3-venv \
    openjdk-17-jdk \
    build-essential \
    flex \
    bison \
    gperf \
    ccache \
    bc \
    jq \
    pkg-config \
    zlib1g-dev \
    libssl-dev \
    libelf-dev \
    libxml2-utils \
    libncurses-dev \
    ca-certificates \
    openssh-client \
    adb \
    fastboot \
    iproute2 \
    net-tools \
    dnsutils \
    bridge-utils \
    rsync \
    file \
    lsof \
    repo \
    && rm -rf /var/lib/apt/lists/*

# Create user safely
RUN useradd -m -s /bin/bash ${USERNAME} || true

RUN usermod -u ${UID} ${USERNAME} || true

RUN groupmod -g ${GID} ${USERNAME} || true

RUN echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" \
    > /etc/sudoers.d/${USERNAME}

ENV PATH=/opt/bin:$PATH

USER ${USERNAME}

WORKDIR /home/${USERNAME}/aosp

RUN git config --global color.ui auto

CMD ["/bin/bash"]