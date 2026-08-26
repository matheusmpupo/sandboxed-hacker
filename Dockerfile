FROM ubuntu:26.04

RUN apt-get update -qq && apt-get install -y \
    curl jq zsh vim git ca-certificates sudo \
    net-tools iproute2 iputils-ping dnsutils \
    libatomic1 \
    && rm -rf /var/lib/apt/lists/*

RUN usermod -l hackbot ubuntu \
    && usermod -d /home/hackbot -m hackbot \
    && groupmod -n hackbot ubuntu \
    && chsh -s /usr/bin/zsh hackbot \
    && echo "hackbot:hackbot" | chpasswd

RUN printf '#!/bin/sh\n\
export NVM_DIR="/home/hackbot/.nvm"\n\
export PNPM_HOME="/home/hackbot/.local/share/pnpm"\n\
export PATH="$PNPM_HOME:$PATH"\n\
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"\n\
exec "$@"\n' > /usr/local/bin/docker-entrypoint \
    && chmod +x /usr/local/bin/docker-entrypoint

USER hackbot
WORKDIR /home/hackbot

ENV HOME=/home/hackbot \
    NVM_DIR=/home/hackbot/.nvm \
    SHELL=/usr/bin/zsh \
    PNPM_HOME=/home/hackbot/.local/share/pnpm \
    PATH=/home/hackbot/.local/share/pnpm:$PATH

RUN curl -o- "https://raw.githubusercontent.com/nvm-sh/nvm/$(curl -s https://api.github.com/repos/nvm-sh/nvm/releases/latest | jq -r '.tag_name')/install.sh" | bash \
    && . "$NVM_DIR/nvm.sh" \
    && nvm install --lts \
    && nvm use --lts \
    && nvm alias default lts/* \
    && npm install -g @anthropic-ai/claude-code

RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

RUN printf 'export NVM_DIR="$HOME/.nvm"\n\
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"\n\
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"\n\
export PNPM_HOME="$HOME/.local/share/pnpm"\n\
export PATH="$PNPM_HOME:$PATH"\n\
' >> ~/.zshrc

ENTRYPOINT ["/usr/local/bin/docker-entrypoint"]
CMD ["/usr/bin/zsh"]
