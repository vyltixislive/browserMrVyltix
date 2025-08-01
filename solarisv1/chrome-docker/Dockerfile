FROM selenium/standalone-chrome:latest

# Install required packages
USER root
RUN apt-get update && apt-get install -y \
    x11vnc \
    xvfb \
    fluxbox \
    novnc \
    websockify \
    net-tools \
    socat \
    procps \
    wget \
    curl \
    supervisor \
    logrotate \
    cron \
    nano \
    htop \
    && rm -rf /var/lib/apt/lists/*

# Set up directories
RUN mkdir -p \
    /var/log/supervisor \
    /var/log/chrome \
    /etc/logrotate.d \
    /etc/supervisor/conf.d

# Set up noVNC
RUN mkdir -p /usr/share/novnc/utils/websockify
RUN ln -s /usr/share/novnc/vnc.html /usr/share/novnc/index.html

# Configure logrotate
COPY logrotate/chrome /etc/logrotate.d/chrome
RUN chmod 644 /etc/logrotate.d/chrome

# Configure supervisor
COPY supervisor/supervisord.conf /etc/supervisor/supervisord.conf
COPY supervisor/chrome.conf /etc/supervisor/conf.d/chrome.conf

# Copy startup script and make it executable
COPY start.sh /opt/bin/start.sh
RUN chmod +x /opt/bin/start.sh

# Set environment variables
ENV DISPLAY=:99 \
    SCREEN_WIDTH=1920 \
    SCREEN_HEIGHT=1080 \
    SCREEN_DEPTH=16 \
    CHROME_OPTS="--no-sandbox --disable-dev-shm-usage --disable-gpu --start-maximized --no-first-run --no-default-browser-check --disable-popup-blocking --disable-default-apps --disable-translate --disable-extensions --remote-debugging-port=9222 --disable-session-crashed-bubble --disable-infobars --window-size=1920,1080 --window-position=0,0 --disable-notifications --user-data-dir=/tmp/chrome-profile" \
    VNC_PASSWORD=secret \
    VNC_PORT=5900 \
    NOVNC_PORT=7900

# Create log files
RUN touch /var/log/xvfb.log \
    /var/log/fluxbox.log \
    /var/log/x11vnc.log \
    /var/log/novnc.log \
    /var/log/chrome/chrome.log \
    && chmod 666 /var/log/*.log /var/log/chrome/*.log

# Set up health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
    CMD wget --spider http://localhost:7900 || exit 1

# Expose VNC and noVNC ports
EXPOSE ${VNC_PORT} ${NOVNC_PORT}

# Run supervisord
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/supervisord.conf"]
