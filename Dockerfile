FROM alpine:3.19

# Install essential packages
RUN apk update && apk add --no-cache \
    xfce4 \
    xfce4-terminal \
    dbus \
    udev \
    font-dejavu \
    font-noto \
    firefox \
    x11vnc \
    novnc \
    websockify \
    xvfb \
    bash \
    curl \
    nano \
    findutils \
    su-exec

# Create a non-root user
RUN addgroup -g 1000 user && \
    adduser -D -u 1000 -G user user && \
    mkdir -p /home/user && \
    chown -R user:user /home/user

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
CMD ["/opt/startup/start-desktop.sh"]
