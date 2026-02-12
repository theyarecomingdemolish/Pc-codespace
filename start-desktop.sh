#!/bin/bash

# Start D-Bus daemon in the background
dbus-daemon --system --nofork &
DBUS_PID=$!
sleep 1

# Start Xvfb (X Virtual Framebuffer)
Xvfb :0 -screen 0 1280x720x24 &
XVFB_PID=$!
sleep 2

# Export display
export DISPLAY=:0

# Start XFCE in the background
startxfce4 &
XFCE_PID=$!
sleep 3

# Start x11vnc with no password authentication
x11vnc -display :0 -forever -nopw -listen localhost &
X11VNC_PID=$!
sleep 1

# Start noVNC websocket proxy
websockify --web=/usr/share/novnc 6080 localhost:5900 &
NOVNC_PID=$!

echo "Desktop environment started!"
echo "Access at http://localhost:6080"

# Wait for processes
wait
