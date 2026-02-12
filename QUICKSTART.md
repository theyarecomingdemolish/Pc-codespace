# Quick Start Guide

## ✅ Your Linux Desktop is Ready!

Your lightweight Linux desktop environment is now running and accessible via **GitHub Codespaces**.

### 🌐 Access Your Desktop (GitHub.dev URL)

The easiest way to access your desktop:

1. **Open the Ports panel** in VS Code:
   - Click the **Ports** tab at the bottom
   - Or press: `Ctrl+Shift+`` (backtick)

2. **Look for "noVNC Desktop (6080)"** in the ports list

3. **Click the globe icon** to open in your browser

   You'll get a URL like: `https://yourcodespace-6080.app.github.dev`

This URL is accessible from anywhere (if you make the port public)!

### 💡 Alternative Access

**Direct localhost (only works inside Codespace):**
```
http://localhost:6080
```

### 🎮 What's Installed

- **OS**: Alpine Linux 3.19 (ultra-lightweight)
- **Desktop**: XFCE 4 (user-friendly, fast)
- **Browser**: Firefox (for web access)
- **Terminal**: xfce4-terminal (Linux command line)
- **Text Editor**: nano (simple file editing)

### 💻 Common Tasks

#### Open Terminal in Desktop
1. Right-click on desktop → "Open Terminal Here"
2. Or click terminal icon in taskbar

#### Install New Applications
```bash
apk add --no-cache <package-name>
```

Example:
```bash
apk add --no-cache git vim python3
```

#### Share Files
- Put files in `shared/` folder (in your Codespace)
- Access them in desktop at `/home/user/shared`

#### Change Resolution
Edit `docker-compose.yml`:
```yaml
- VNC_RESOLUTION=1920x1080
```

Then restart:
```bash
docker-compose down && docker-compose up --build
```

### 🛑 Desktop Commands

**Start:**
```bash
docker-compose up --build
```

**Stop:**
```bash
docker-compose down
```

**Restart:**
```bash
docker-compose restart
```

**View logs:**
```bash
docker-compose logs -f
```

### 📊 Performance

Lightweight setup optimized for Codespaces:
- Only ~300MB RAM when idle
- Fast Alpine Linux base
- Responsive XFCE interface
- Great for remote development

### ⚡ Troubleshooting

| Issue | Solution |
|-------|----------|
| Port not in Ports panel | Restart container: `docker-compose downs && docker-compose up` |
| Desktop loads blank | Wait 10-15 seconds, refresh browser |
| Slow performance | Close Firefox, reduce resolution |
| Can't see shared files | Check `shared/` folder exists |

### 🔐 Make Port Public (Optional)

To access from anywhere:
1. Open Ports panel
2. Right-click "noVNC Desktop (6080)"
3. Select "Port Visibility" → "Public"
4. Copy and share the link!

### 🔧 Advanced

**VNC Client (instead of web browser):**
- Host: `localhost`
- Port: `5900`
- No password

**Pre-install apps in Docker:**
Edit `Dockerfile` and add:
```dockerfile
RUN apk add --no-cache git vim python3
```

Then rebuild:
```bash
docker-compose up --build
```

---

### Need More Help?

See full docs: [README.md](README.md)

Enjoy your cloud Linux desktop! 🚀
