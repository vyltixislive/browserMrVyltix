FROM selenium/standalone-chrome:latest

# Install x11vnc and dependencies
USER root
RUN apt-get update && apt-get install -y \
    x11vnc \
    xvfb \
    fluxbox \
    novnc \
    websockify \
    net-tools \
    socat

# Set up noVNC
RUN mkdir -p /usr/share/novnc/utils/websockify
RUN ln -s /usr/share/novnc/vnc.html /usr/share/novnc/index.html

# Copy startup script
COPY start.sh /opt/bin/start.sh
RUN chmod +x /opt/bin/start.sh

# Set display port
ENV DISPLAY=:99

# Expose VNC and noVNC ports
EXPOSE 5900 7900

# Start script
CMD ["/opt/bin/start.sh"]
