#!/usr/bin/env bash
set -ex
DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "${DOTFILES_DIR}/common/helpers.sh"

sudo apt update
sudo apt upgrade

# SSH/herdr 원격 접속 시 클라이언트의 LC_ALL=ko_KR.UTF-8이 전달될 수 있으므로 로케일 생성
sudo apt-get install -y locales
sudo locale-gen ko_KR.UTF-8

# https://github.com/settings/keys
ssh-keygen -t ed25519 -C "d@nielku.com"
cat ~/.ssh/id_ed25519.pub

# Tailscale
is_installed tailscale || curl -fsSL https://tailscale.com/install.sh | sh

# https://brew.sh/
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
append_if_missing 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' ~/.zprofile
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
sudo apt-get install build-essential
brew_install gcc
brew doctor

brew_install curl
brew_install wget
brew_install tree
