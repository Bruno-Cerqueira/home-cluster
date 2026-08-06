FROM lscr.io/linuxserver/webtop:ubuntu-xfce-kasm-0e6f6e26-ls36

ENV PATH="/usr/games:/usr/local/bin:${PATH}"

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        wget \
        unzip \
        ca-certificates \
        mgba-qt \
        libqt6multimedia6 \
        libqt6widgets6 \
        libfaad2 \
        libarchive13 \
        libenet7 \
        && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -y wget ca-certificates && \
    wget -O /tmp/sunshine.deb \
      https://github.com/LizardByte/Sunshine/releases/latest/download/sunshine-ubuntu-24.04-amd64.deb && \
    apt-get install -y /tmp/sunshine.deb && \
    rm -f /tmp/sunshine.deb && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Instalar melonDS 1.1 desde GitHub
RUN wget -O /tmp/melonds.zip \
    https://github.com/melonDS-emu/melonDS/releases/download/1.1/melonDS-1.1-ubuntu-x86_64.zip && \
    unzip /tmp/melonds.zip -d /opt/melonds && \
    chmod +x /opt/melonds/melonDS && \
    ln -s /opt/melonds/melonDS /usr/local/bin/melonds && \
    rm -f /tmp/melonds.zip