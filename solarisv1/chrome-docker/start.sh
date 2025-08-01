#!/bin/bash

# Set error handling
set -e

# Function to check if a process is running
is_process_running() {
    pgrep -f "$1" > /dev/null
}

# Function to start Chrome
start_chrome() {
    echo "Starting Chrome..."
    export DISPLAY=:99
    google-chrome \
        --no-sandbox \
        --disable-dev-shm-usage \
        --disable-gpu \
        --start-maximized \
        --no-first-run \
        --no-default-browser-check \
        --disable-popup-blocking \
        --disable-default-apps \
        --disable-translate \
        --disable-extensions \
        --remote-debugging-port=9222 \
        --disable-session-crashed-bubble \
        --disable-infobars \
        --window-size=1920,1080 \
        --window-position=0,0 \
        --disable-notifications \
        --user-data-dir=/tmp/chrome-profile \
        --disable-software-rasterizer \
        --disable-gpu-compositing \
        --disable-accelerated-2d-canvas \
        --no-zygote \
        --single-process \
        --disable-features=VizDisplayCompositor \
        --disable-threaded-animation \
        --disable-threaded-scrolling \
        --disable-in-process-stack-traces \
        --disable-logging \
        --silent \
        https://www.google.com &
    CHROME_PID=$!
    echo "Chrome started with PID: $CHROME_PID"
}

# Function to monitor and restart Chrome if needed
monitor_chrome() {
    while true; do
        if ! is_process_running "google-chrome"; then
            echo "Chrome is not running. Restarting..."
            start_chrome
        fi
        sleep 10
    done
}

# Start Xvfb
echo "Starting Xvfb..."
Xvfb :99 -screen 0 1920x1080x16 -ac -pn -noreset > /var/log/xvfb.log 2>&1 &

# Start fluxbox
echo "Starting Fluxbox..."
fluxbox > /var/log/fluxbox.log 2>&1 &

# Start x11vnc
echo "Starting x11vnc..."
x11vnc -forever -usepw -create -display :99 -rfbport 5900 -shared -o /var/log/x11vnc.log 2>&1 &

# Start noVNC
echo "Starting noVNC..."
/usr/share/novnc/utils/novnc_proxy --vnc localhost:5900 --listen 7900 > /var/log/novnc.log 2>&1 &

# Start Chrome
start_chrome

# Start monitoring
monitor_chrome &

# Keep the container running
tail -f /dev/null
