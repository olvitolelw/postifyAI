# Landing Page Documentation

## Overview
PostifyAI now includes a beautiful, modern landing page that showcases the application's features and provides easy access to the main Streamlit interface.

## Features
- **Modern Design**: Gradient animations, glassmorphism effects, and smooth transitions
- **Responsive**: Works perfectly on desktop, tablet, and mobile devices
- **Feature Showcase**: Highlights all key capabilities of postifyAI
- **SEO Optimized**: Proper meta tags and semantic HTML
- **Fast Loading**: Minimal dependencies, pure CSS animations

## Structure
- `index.html` - Main landing page with embedded CSS and JavaScript
- `serve_landing.py` - Simple Python HTTP server for serving static files
- `start.sh` - Startup script that runs both the landing page and Streamlit app

## Deployment Options

### Option 1: Docker (Recommended)
The landing page is automatically included when running the Docker container:

```bash
# Run with both landing page (port 80) and app (port 8501)
docker run -p 80:80 -p 8501:8501 dontic/postifyai:latest
```

Access:
- Landing Page: http://localhost
- Streamlit App: http://localhost:8501

### Option 2: Docker Compose
Use the included docker-compose.yml:

```bash
docker-compose up -d
```

### Option 3: Local Development
Run both services locally:

```bash
# Make the script executable
chmod +x start.sh

# Start both services
./start.sh
```

Or run them separately:

```bash
# Terminal 1 - Landing page
python3 serve_landing.py

# Terminal 2 - Streamlit app
streamlit run app.py
```

## Customization

### Changing the Port
Edit `serve_landing.py` and change the PORT variable:

```python
PORT = 8080  # Change to your desired port
```

### Modifying the Design
Edit `index.html` to customize:
- Colors in the `:root` CSS variables
- Feature cards content
- Call-to-action text
- Footer links

### Using a Different Web Server
For production deployments, consider using nginx or Apache instead of the Python HTTP server:

**nginx.conf example:**
```nginx
server {
    listen 80;
    server_name your-domain.com;
    root /app;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }

    location /app/ {
        proxy_pass http://localhost:8501/;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
```

## Troubleshooting

### Port 80 Permission Denied
On Linux, port 80 requires root privileges. Either:
- Run with sudo: `sudo ./start.sh`
- Use a higher port (e.g., 8080)
- Use Docker (recommended)

### Landing Page Not Loading
1. Check if the server is running: `ps aux | grep serve_landing`
2. Verify the index.html file exists
3. Check firewall settings

### Streamlit App Link Not Working
The landing page automatically detects the environment and adjusts links. If running on a custom domain, update the CTA button hrefs in index.html.

## Assets
The landing page uses existing assets from the repository:
- `demo/assets/logo.svg` - PostifyAI logo
- `assets/favicon.ico` - Browser favicon

## Browser Support
- Chrome/Edge: ✅ Full support
- Firefox: ✅ Full support
- Safari: ✅ Full support
- Opera: ✅ Full support
- IE11: ⚠️ Limited support (no CSS Grid)
