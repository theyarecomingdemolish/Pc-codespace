# Lightweight Linux Desktop in GitHub Codespaces

A fully functional Linux desktop environment running on Alpine Linux + XFCE, accessible directly from your browser via GitHub Codespaces!

## ⭐ Features

- **Lightweight**: Alpine Linux (3.6MB) + XFCE 4
- **Web-Based**: Access via noVNC in any browser
- **GitHub.dev URL**: Get an auto-generated link like `https://yourcodespace-6080.app.github.dev`
- **Pre-installed**: Firefox, terminal, text editor
- **File Sharing**: Built-in `shared/` folder sync
- **Optimized**: ~300MB RAM at idle - perfect for Codespaces

## 🚀 Quick Start

### 1. Start the Desktop
```bash
cd /workspaces/Pc-codespace
docker-compose up --build
```

### 2. Access via GitHub.dev URL
- Open **Ports** panel in VS Code (Ctrl+Shift+`)
- Find **"noVNC Desktop (6080)"**
- Click the globe icon 🌐
- Your browser opens to the desktop!

**URL Format:** `https://<your-codespace-name>-6080.app.github.dev`

### 3. That's it!
No password needed. Desktop loads instantly.

## 📖 Documentation

- **Quick Start**: See [QUICKSTART.md](QUICKSTART.md)
- **What's Inside**: Firefox, XFCE desktop, terminal, nano editor
- **File Sharing**: Use `shared/` folder to exchange files
- **Terminal**: Right-click desktop or click taskbar icon

## 🛠️ Managing the Desktop

| Task | Command |
|------|---------|
| Start | `docker-compose up --build` |
| Stop | `docker-compose down` |
| Restart | `docker-compose restart` |
| Logs | `docker-compose logs -f` |

## 🎯 Access Methods

### Method 1: GitHub.dev URL (Recommended)
- From Ports panel in VS Code
- Works from anywhere (if port is public)
- No setup needed
- Example: `https://workspace-6080.app.github.dev`

### Method 2: Localhost
- Only works inside Codespace
- URL: `http://localhost:6080`
- Good for quick testing

### Method 3: VNC Client (Advanced)
- Host: `localhost`
- Port: `5900`
- No password
- Works with: VNC Viewer, macOS Screen Sharing, etc.

## 🔄 File Sharing

### Send Files to Desktop
1. Put files in `./shared` folder
2. They appear in `/home/user/shared` inside the desktop

### Save Files from Desktop
Desktop can access and modify anything in `/home/user/shared`

## 🎨 Customization

### Change Screen Resolution
Edit `docker-compose.yml`:
```yaml
environment:
  - VNC_RESOLUTION=1920x1080  # Change to desired size
```

Then restart:
```bash
docker-compose down && docker-compose up --build
```

### Install Additional Software
Inside the desktop terminal:
```bash
apk add --no-cache git python3 vim nodejs
```

### Pre-install Apps
Edit `Dockerfile` and add to the RUN command:
```dockerfile
RUN apk add --no-cache \
    git \
    python3 \
    vim \
    nodejs \
    npm
```

Then rebuild:
```bash
docker-compose up --build
```

## 📊 Performance Details

| Metric | Value |
|--------|-------|
| Base Image Size | 3.19 Alpine = 3.6MB |
| RAM at Idle | ~300MB |
| RAM with Firefox | ~600MB |
| Startup Time | 10-15 seconds |
| Startup Disk Space | ~500MB |

Perfect for Codespaces with their 2GB+ RAM allocation!

## 🐛 Troubleshooting

### "Ports panel doesn't show my port"
- Wait a few seconds and refresh
- Or restart: `docker-compose down && docker-compose up`

### "Desktop shows blank/loading forever"
- Wait 10-15 seconds (first startup is slower)
- Refresh browser (Ctrl+R)
- Check logs: `docker-compose logs`

### "Can't access from outside Codespace"
- Make port public: Right-click in Ports panel → "Port Visibility" → "Public"
- Or access via localhost from inside Codespace

### "Safari/iOS can't connect"
- Works on Safari! Try refreshing or reconnecting
- Some iOS VPN apps may block - try disabling temporarily

### "Firefox is slow"
- Close other tabs
- Try reducing resolution: `VNC_RESOLUTION=1024x768`
- Firefox is the heaviest app - consider using other tools

## 📦 What's Included

**OS:** Alpine Linux 3.19
- Tiny base image (3.6MB)
- Fast boot time
- Minimal resource usage

**Desktop:** XFCE 4
- Lightweight but feature-rich
- Responsive and familiar UI
- Great for remote access

**Display:** VNC + noVNC
- VNC Server: Efficient protocol
- noVNC: Browser-based client
- No plugins needed

**Pre-installed Apps:**
- Firefox (web browser)
- xfce4-terminal (command line)
- nano (text editor)
- curl, wget, git (utilities)

## 🔐 Security Notes

- No password on web interface (designed for private use)
- Runs inside Docker container
- Only expose ports you intend to share
- Codespaces handles SSL/HTTPS automatically

## 🌐 Sharing Your Desktop

1. Open **Ports** panel
2. Right-click "noVNC Desktop (6080)"
3. Select "Port Visibility" → "Public"
4. Share the github.dev URL with colleagues!

They can access your desktop without installing anything.

## 🛑 Stopping the Desktop

```bash
docker-compose down
```

This stops the container but keeps your data. Start anytime with:
```bash
docker-compose up --build
```

## 📞 Need Help?

1. Check [QUICKSTART.md](QUICKSTART.md) for common questions
2. Review logs: `docker-compose logs -f`
3. Restart: `docker-compose down && docker-compose up --build`
4. Browser cache: Try Ctrl+Shift+Delete to clear cache

## 🚀 Advanced Usage

### Using Desktop from Terminal
SSH access to the running Linux:
```bash
docker exec -it linux-desktop bash
```

### View Running Processes
```bash
docker stats linux-desktop
```

### Customize Startup
Edit `start-desktop.sh` to run custom commands on boot

### Build Custom Image
Create your own Dockerfile extending this one

---

**Enjoy your personal Linux desktop in the cloud!** 🎉

Built for GitHub Codespaces. Works with any Docker-compatible environment.
