#!/usr/bin/env zsh
set -ex
DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "${DOTFILES_DIR}/common/helpers.sh"

# https://github.com/pyenv/pyenv-installer
brew_install pyenv
# Python 3.12는 OpenSSL 4로 빌드되지 않으므로 openssl@3 필요 (pyenv가 자동으로 찾아 사용)
brew_install openssl@3

append_if_missing '# pyenv' ~/.zshrc
append_if_missing 'export PYENV_ROOT="$HOME/.pyenv"' ~/.zshrc
append_if_missing 'command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"' ~/.zshrc
append_if_missing 'eval "$(pyenv init -)"' ~/.zshrc

pyenv install --list | grep '^ *3\.'
pyenv install -s 3.12
pyenv global 3.12
pyenv versions

pyenv exec pip install --upgrade pip

# https://github.com/nvm-sh/nvm#install--update-script
brew_install nvm

append_if_missing '# nvm' ~/.zshrc
append_if_missing 'export NVM_DIR="$HOME/.nvm"' ~/.zshrc
append_if_missing '[ -s "$(brew --prefix)/opt/nvm/nvm.sh" ] && \. "$(brew --prefix)/opt/nvm/nvm.sh"' ~/.zshrc
append_if_missing '[ -s "$(brew --prefix)/opt/nvm/etc/bash_completion.d/nvm" ] && \. "$(brew --prefix)/opt/nvm/etc/bash_completion.d/nvm"' ~/.zshrc

mkdir -p ~/.nvm
# nvm은 셸 함수이고 스크립트는 .zshrc를 읽지 않으므로 직접 로드
export NVM_DIR="$HOME/.nvm"
. "$(brew --prefix)/opt/nvm/nvm.sh" --no-use
nvm ls-remote
nvm install 'lts/*'
nvm alias default 'lts/*'
nvm use default
nvm ls

npm install -g npm
# Node 25+에는 corepack이 포함되지 않으므로 npm으로 설치
npm install -g pnpm

# Docker
# https://docs.docker.com/desktop/wsl/
# https://docs.docker.com/engine/install/ubuntu/

# https://github.com/bcicen/ctop
brew_install ctop
# https://github.com/jesseduffield/lazydocker
brew_install lazydocker

# Claude Code
is_installed claude-code || curl -fsSL https://claude.ai/install.sh | bash
append_if_missing '# claude code' ~/.zshrc
append_if_missing 'export PATH="$HOME/.local/bin:$PATH"' ~/.zshrc
# Gemini CLI
npm list -g @google/gemini-cli >/dev/null 2>&1 || npm install -g @google/gemini-cli
# Codex
npm list -g @openai/codex >/dev/null 2>&1 || npm i -g @openai/codex
