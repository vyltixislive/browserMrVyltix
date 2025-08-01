# Chrome in Docker with noVNC - 24/7 Operation

![Chrome in Docker](https://img.shields.io/badge/status-24%2F7%20ready-success)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker Pulls](https://img.shields.io/docker/pulls/yourusername/chrome-vnc)](https://hub.docker.com/r/yourusername/chrome-vnc)

This setup allows you to run Google Chrome in a Docker container and access it via a web browser using noVNC. Perfect for running a persistent, browser-based application 24/7 with automatic recovery and monitoring.

## 🚀 Features

- **24/7 Uptime**: Automatic process monitoring and recovery
- **Resource Management**: Optimized Chrome flags and process management
- **Logging**: Comprehensive logging with log rotation
- **Health Checks**: Built-in health monitoring
- **Easy Access**: Web-based VNC client (noVNC)
- **Customizable**: Environment variables for easy configuration

## 🚀 Quick Start

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)
- [Git](https://git-scm.com/downloads)
- At least 2GB of free RAM (4GB recommended)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/chrome-docker.git
   cd chrome-docker
   ```

2. **Build and start the container**
   ```bash
   docker-compose up -d --build
   ```
   The first build might take a few minutes as it downloads the required images.

3. **Access Chrome**
   Open your web browser and navigate to:
   ```
   http://localhost:7900
   ```
   - When prompted for a password, use: `secret`
   - The password can be changed by setting the `VNC_PASSWORD` environment variable

4. **Monitor the container**
   ```bash
   # View logs
   docker-compose logs -f
   
   # Check container status
   docker-compose ps
   
   # View resource usage
   docker stats
   ```

5. **Stop the container** (when needed)
   ```bash
   docker-compose down
   ```

## 🔄 24/7 Operation

This setup includes several features to ensure 24/7 operation:

- **Process Monitoring**: Supervisor monitors all processes and restarts them if they fail
- **Health Checks**: Docker health checks ensure the container is responsive
- **Log Rotation**: Logs are automatically rotated to prevent disk usage issues
- **Resource Limits**: Container resources are limited to prevent system overload
- **Automatic Recovery**: If Chrome crashes, it will be automatically restarted

### Running as a Service (Linux)

To run the container as a systemd service (for production use on Linux):

1. Create a systemd service file at `/etc/systemd/system/chrome-docker.service`:
   ```ini
   [Unit]
   Description=Chrome in Docker with noVNC
   After=docker.service
   Requires=docker.service

   [Service]
   Restart=always
   WorkingDirectory=/path/to/chrome-docker
   ExecStart=/usr/local/bin/docker-compose up
   ExecStop=/usr/local/bin/docker-compose down

   [Install]
   WantedBy=multi-user.target
   ```

2. Enable and start the service:
   ```bash
   sudo systemctl daemon-reload
   sudo systemctl enable chrome-docker.service
   sudo systemctl start chrome-docker.service
   ```

## ⚙️ Configuration

You can customize the container using environment variables in the `docker-compose.yml` file:

```yaml
environment:
  - DISPLAY=:99
  - SCREEN_WIDTH=1920
  - SCREEN_HEIGHT=1080
  - SCREEN_DEPTH=16
  - CHROME_OPTS=...
  - VNC_PASSWORD=secret
  - VNC_PORT=5900
  - NOVNC_PORT=7900
```

### Common Customizations

#### Change Default URL
Modify the `CHROME_OPTS` environment variable in `docker-compose.yml`:

```yaml
environment:
  - CHROME_OPTS=--no-sandbox ... https://www.your-preferred-url.com
```

#### Change Screen Resolution
Update these environment variables in `docker-compose.yml`:

```yaml
environment:
  - SCREEN_WIDTH=1920
  - SCREEN_HEIGHT=1080
  - SCREEN_DEPTH=16
```

#### Change VNC Password
Update the `VNC_PASSWORD` environment variable in `docker-compose.yml`:

```yaml
environment:
  - VNC_PASSWORD=yournewpassword
```

#### Resource Limits
Adjust the resource limits in `docker-compose.yml`:

```yaml
deploy:
  resources:
    limits:
      cpus: '2'
      memory: 4G
    reservations:
      cpus: '1'
      memory: 2G
```

## 🚀 Deployment

### Docker Hub
You can build and push this to Docker Hub:

```bash
docker build -t yourusername/chrome-vnc .
docker push yourusername/chrome-vnc
```

### Kubernetes
A sample Kubernetes deployment file is provided in the `k8s` directory. To deploy:

```bash
kubectl apply -f k8s/deployment.yaml
```

### Cloud Providers
For 24/7 operation, consider deploying to a cloud provider:

- **AWS**: Use ECS or EKS with auto-scaling
- **Google Cloud**: Use GKE with node auto-provisioning
- **Azure**: Use AKS with cluster autoscaler
- **DigitalOcean**: Use Kubernetes with auto-scaling nodes

### Monitoring
For production use, consider adding monitoring:

1. **Prometheus + Grafana**: For metrics and dashboards
2. **ELK Stack**: For log aggregation
3. **Uptime Robot**: For uptime monitoring
4. **Health Checks**: Configure HTTP health checks on port 7900

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Based on Selenium Chrome Docker image
- Uses noVNC for browser-based VNC client
