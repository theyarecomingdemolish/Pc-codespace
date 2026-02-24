FROM ubuntu:22.04

# Prevent interactive prompts during build
ENV DEBIAN_FRONTEND=noninteractive

# Install essential packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    xfce4 \
    xfce4-terminal \
    dbus \
    dbus-x11 \
    udev \
    fonts-dejavu \
    fonts-noto \
    x11vnc \
    novnc \
    websockify \
    xvfb \
    bash \
    curl \
    wget \
    xz-utils \
    nano \
    sudo \
    ca-certificates \
    libxrender1 \
    libxcb1 \
    libdbus-1-3 \
    libgtk-3-0 \
    libpulse0 \
    libasound2 \
    libatk1.0-0 \
    libcups2 \
    libglib2.0-0 \
    libx11-6 \
    libxext6 \
    libxrandr2 \
    && rm -rf /var/lib/apt/lists/*

# Download and install Firefox from Mozilla
RUN cd /tmp && \
    wget -q 'https://download.mozilla.org/?product=firefox-latest-ssl&os=linux64&lang=en-US' -O firefox.tar.bz2 && \
    tar -xf firefox.tar.bz2 && \
    mv firefox /usr/local/lib/ && \
    ln -s /usr/local/lib/firefox/firefox /usr/local/bin/firefox && \
    rm firefox.tar.bz2

# Create a non-root user with sudo privileges
RUN groupadd -g 1000 user && \
    useradd -m -u 1000 -g user -s /bin/bash user && \
    mkdir -p /home/user && \
    chown -R user:user /home/user && \
    echo 'user ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/user && \
    chmod 0440 /etc/sudoers.d/user

# Set up VNC configuration
RUN mkdir -p /home/user/.vnc && \
    chown -R user:user /home/user/.vnc

# Create startup script
RUN mkdir -p /opt/startup
COPY start-desktop.sh /opt/startup/start-desktop.sh
RUN chmod +x /opt/startup/start-desktop.sh

# Set environment variables
ENV DISPLAY=:0 \
    VNC_RESOLUTION=1280x720 \
    VNC_COL_DEPTH=24 \
    VNC_PORT=5900 \
    NOVNC_PORT=6080

# Expose ports
EXPOSE 5900 6080

# Run as non-root user
USER user
WORKDIR /home/user

# Start the desktop
CMD ["/bin/bash", "/opt/startup/start-desktop.sh"]
