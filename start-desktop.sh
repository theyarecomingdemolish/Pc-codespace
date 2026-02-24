#!/bin/bash

# Create X11 socket directory with proper permissions
mkdir -p /tmp/.X11-unix
chmod 1777 /tmp/.X11-unix

# Start Xvfb (X Virtual Framebuffer)
echo "Starting X Virtual Framebuffer..."
Xvfb :0 -screen 0 1280x720x24 -ac +extension GLX +render -noreset 2>&1 | grep -v "Could not init" &
XVFB_PID=$!
sleep 2

# Export display
export DISPLAY=:0

# Start D-Bus session daemon
echo "Starting D-Bus daemon..."
if command -v dbus-launch &> /dev/null; then
    eval $(dbus-launch --sh-syntax)
else
    # Fallback: start dbus daemon manually
    mkdir -p /run/dbus
    dbus-daemon --session --nofork &
fi
sleep 1

# Start XFCE in the background
echo "Starting XFCE4 desktop..."
startxfce4 > /dev/null 2>&1 &
XFCE_PID=$!
sleep 4

# Start x11vnc with no password authentication
echo "Starting VNC server..."
x11vnc -display :0 -forever -nopw -listen localhost 2>&1 | grep -v "INFO: " &
X11VNC_PID=$!
sleep 1

# Start noVNC websocket proxy
echo "Starting noVNC proxy..."
websockify --web=/usr/share/novnc 6080 localhost:5900 > /dev/null 2>&1 &
NOVNC_PID=$!

echo ""
echo "========================================="
echo "Desktop environment started!"
echo "Access at http://localhost:6080"
echo "========================================="
echo ""

# Wait for processes
wait
