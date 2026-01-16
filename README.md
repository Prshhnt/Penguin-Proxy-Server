# 🐧 Penguin Proxy Server

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-0.0.1-blue.svg)](https://github.com/Prshhnt/Penguin-Proxy-Server)

A self-hosted tunneling server that exposes your localhost to the world for easy testing and sharing. Fully compatible with localtunnel clients and optimized for Windows environments.

> **Note:** This project is a customized fork of [localtunnel/server](https://github.com/localtunnel/server) by Roman Shtylman, enhanced with full Windows compatibility and modern tooling. See [Roadmap](#roadmap) for upcoming features.

## ✨ Features

- 🐧 **Windows-First Design** - Fully compatible with Windows, macOS, and Linux
- 🔒 **Self-Hosted** - Complete control over your tunneling infrastructure
- 🚀 **Easy Setup** - Get running in minutes with npm
- 🔌 **Compatible** - Works with standard localtunnel clients
- 📡 **REST API** - Programmatic access to tunnel management
- 🎯 **No Root Required** - Runs on non-privileged ports

## Prerequisites

- Node.js 10.x or higher
- npm or yarn package manager
- (Optional) A domain with wildcard DNS configured for production use

## Installation

```bash
# Clone the repository
git clone https://github.com/Prshhnt/Penguin-Proxy-Server.git
cd Penguin-Proxy-Server

# Install dependencies
npm install
```

## 🚀 Quick Start

### Starting the Server

```bash
# Start on port 3000 (recommended for development)
npm start -- --port 3000

# Start on port 80 (requires admin/sudo for production)
sudo npm start -- --port 80
```

The server will start and display:
```
penguin-proxy server listening on port: 3000
```

### Connecting Clients

Once your server is running, clients can connect using the localtunnel client:

```bash
# Using npx (no installation required)
npx localtunnel --host http://localhost:3000 --port 8080

# Using installed localtunnel
lt --host http://localhost:3000 --port 8080
```

You will receive a URL like: `https://brave-tiger-42.localhost:3000`

### Server Options

```bash
# Custom port
npm start -- --port 3000

# Custom bind address
npm start -- --address 127.0.0.1

# Custom domain (for production with DNS)
npm start -- --domain tunnel.yourdomain.com

# Enable HTTPS mode
npm start -- --secure

# Set maximum TCP sockets per client
npm start -- --max-sockets 10
```

## 🌐 Production Deployment

### DNS Configuration

For production use, configure your DNS:

1. Add an A record for your domain: `tunnel.yourdomain.com → YOUR_SERVER_IP`
2. Add a wildcard A record: `*.tunnel.yourdomain.com → YOUR_SERVER_IP`

### With Reverse Proxy (Recommended)

Use nginx or another reverse proxy for SSL termination:

```bash
# Start server on internal port
npm start -- --port 3000 --domain tunnel.yourdomain.com
```

### Docker Deployment

```dockerfile
# Build image
docker build -t penguin-proxy-server .

# Run container
docker run -d \
  --name penguin-proxy \
  --restart always \
  -p 3000:3000 \
  penguin-proxy-server --port 3000
```

## 📚 API Documentation

### Endpoints

#### `GET /api/status`

Returns server status and statistics.

**Response:**
```json
{
  "tunnels": 5,
  "mem": {
    "rss": 54497280,
    "heapTotal": 13660160,
    "heapUsed": 11841832,
    "external": 3234533,
    "arrayBuffers": 175283
  }
}
```

#### `GET /?new`

Request a new tunnel with a randomly generated subdomain.

**Response:**
```json
{
  "id": "brave-panda-42",
  "port": 19306,
  "max_conn_count": 10,
  "url": "http://brave-panda-42.localhost:3000"
}
```

#### `GET /<subdomain>`

Request a specific subdomain for your tunnel.

**Example:** `GET /my-custom-name`

**Response:**
```json
{
  "id": "my-custom-name",
  "port": 19307,
  "max_conn_count": 10,
  "url": "http://my-custom-name.localhost:3000"
}
```

**Note:** Subdomains must be lowercase, 4-63 characters, alphanumeric with hyphens.

#### `GET /api/tunnels/<id>/status`

Get status of a specific tunnel.

**Response:**
```json
{
  "connected_sockets": 3
}
```

## 💻 Development

### Running Tests

```bash
npm test
```

### Development Mode

Run with auto-reload on code changes:

```bash
npm run dev
```

### Debug Mode

Enable debug logging:

```bash
# Windows (PowerShell)
$env:DEBUG='penguin-proxy*'; npm start -- --port 3000

# Linux/Mac
DEBUG='penguin-proxy*' npm start -- --port 3000
```

## 🏗️ Architecture

Penguin Proxy Server uses:
- **Koa.js** - Web framework for handling HTTP requests
- **net.createServer** - TCP server for tunnel connections
- **TunnelAgent** - Custom HTTP agent for managing tunnel socket pools
- **ClientManager** - Manages active tunnel clients and their lifecycle

## 🪟 Windows Compatibility

This server is specifically optimized for Windows:
- ✅ Cross-platform npm scripts with explicit `node -r esm` invocation
- ✅ Uses standard shebangs compatible with Windows Node.js
- ✅ Default port 3000 (no administrator privileges required)
- ✅ Works with Windows PowerShell and Command Prompt
- ✅ Compatible with WSL2

## 🔧 Troubleshooting

### Port 80 Access Denied

On Windows, port 80 requires administrator privileges:
```bash
# Run PowerShell as Administrator, then:
npm start -- --port 80
```

Or use a non-privileged port like 3000.

### Server Exits Immediately

Ensure you're specifying a port:
```bash
npm start -- --port 3000
```

### Client Connection Refused

1. Verify server is running: `netstat -ano | findstr :3000`
2. Check firewall settings
3. Ensure client is using correct `--host` URL

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Roadmap

Upcoming features planned for Penguin Proxy Server:

### 🚀 Planned Features

- [ ] **Web Dashboard** - Real-time monitoring and management UI for active tunnels
- [ ] **Authentication System** - API key and token-based authentication for tunnel creation
- [ ] **Custom Subdomains** - Reserved subdomain names for authenticated users
- [ ] **Rate Limiting** - Configurable rate limits per client/tunnel
- [ ] **Webhook Support** - Notifications for tunnel events (connect, disconnect, errors)
- [ ] **Metrics & Analytics** - Detailed traffic statistics and connection logs
- [ ] **TLS/SSL Support** - Built-in Let's Encrypt integration for automatic HTTPS
- [ ] **Load Balancing** - Distribute traffic across multiple backend connections
- [ ] **Access Control** - IP whitelisting/blacklisting per tunnel
- [ ] **Tunnel Persistence** - Session recovery and reconnection handling
- [ ] **Custom Headers** - Inject custom headers into proxied requests
- [ ] **WebSocket Improvements** - Enhanced WebSocket connection stability

### 📋 Future Considerations

- Database integration for tunnel persistence
- Multi-region server clustering
- GraphQL API alongside REST
- CLI management tools
- Docker Compose configurations for quick deployment

Contributions and feature requests are welcome! Open an issue to discuss new features.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**Prshhnt** 🐧
- GitHub: [@Prshhnt](https://github.com/Prshhnt)
- Project: [Penguin-Proxy-Server](https://github.com/Prshhnt/Penguin-Proxy-Server)

## 💬 Support

If you encounter any issues or have questions:
- Open an issue on [GitHub Issues](https://github.com/Prshhnt/Penguin-Proxy-Server/issues)
- Check existing issues for solutions

---

**Made with 🐧 by Prshhnt**
