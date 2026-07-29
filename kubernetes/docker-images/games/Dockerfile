FROM lscr.io/linuxserver/webtop:ubuntu-xfce-kasm-0e6f6e26-ls36

ENV PATH="/usr/games:/usr/local/bin:${PATH}"

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        mgba-qt \
        wget \
        unzip \
        ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Instalar melonDS 1.1 desde GitHub
RUN wget -O /tmp/melonds.zip \
    https://github.com/melonDS-emu/melonDS/releases/download/1.1/melonDS-1.1-ubuntu-x86_64.zip && \
    unzip /tmp/melonds.zip -d /opt/melonds && \
    chmod +x /opt/melonds/melonDS && \
    ln -s /opt/melonds/melonDS /usr/local/bin/melonds && \
    rm -f /tmp/melonds.zip
