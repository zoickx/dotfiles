FROM archlinux:base-devel

RUN pacman -S --noconfirm archlinux-keyring && \
    pacman -Syu --noconfirm && \
    pacman -S --noconfirm git

RUN useradd --shell=/bin/sh build && usermod -L build && \
    echo "build ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers && \
    echo "root ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

USER build
WORKDIR /tmp

RUN git clone --single-branch --depth=1 https://aur.archlinux.org/aura-bin.git
RUN cd aura-bin && \
    makepkg -si --noconfirm

USER root
WORKDIR /

# yes, sudo as root, see https://github.com/fosskers/aura/issues/790
RUN sudo aura -S --noconfirm \
    zsh \
    zoxide \
    starship \
    \
    zip \
    unzip \
    htop \
    wget \
    aria2 \
    rsync \
    openssh \
    \
    eza \
    fd \
    ripgrep \
    bat \
    dua-cli \
    procs \
    tealdeer \
    bottom \
    gitui \
    \
    neovim \
    fzf \
    ranger \
    \
    cryfs \
    gocryptfs \
    \
    yt-dlp \
    rclone \
    \
    wl-clipboard \
    \
    unarchiver

# Cleanup
RUN userdel build && \
    sed -i '/build ALL=(ALL) NOPASSWD: ALL/d' /etc/sudoers && \
    sed -i '/root ALL=(ALL) NOPASSWD: ALL/d' /etc/sudoers && \
    rm -rf \
       /tmp/* \
       /var/cache/pacman/pkg/*
