# 🌐 Accessing Your Desktop via GitHub.dev URL

Your Linux desktop is automatically exposed through GitHub Codespaces with a **github.dev URL**.

## Getting Your Link (3 Steps)

### 1️⃣ Open the Ports Panel
In VS Code, press:
```
Ctrl+Shift+` (backtick)
```
Or go to: **View → Ports**

You'll see a panel at the bottom showing all exposed ports.

### 2️⃣ Find "noVNC Desktop (6080)"
Look for an entry labeled:
```
noVNC Desktop  6080
```

### 3️⃣ Click the Globe Icon 🌐
Click the globe/link icon next to the port entry.

Your browser automatically opens your desktop at a URL like:
```
https://your-codespace-name-6080.app.github.dev
```

## 🎯 That's It!

You now have a unique, shareable link to your desktop.

## 📤 Share Your Desktop (Optional)

### Make Port Public
1. Right-click "noVNC Desktop (6080)" in Ports panel
2. Select **"Port Visibility" → "Public"**
3. Copy the github.dev URL
4. Share with colleagues!

### Make Port Private (Default)
Only you can access it from your authenticated GitHub session.

### Make Port Private Again
1. Right-click the port
2. Select **"Port Visibility" → "Private"**

## 🔄 What If the URL Changes?

When you restart your Codespace, the port number (6080) stays the same, but the codespace name might be different.

**The URL will be:**
```
https://new-codespace-name-6080.app.github.dev
```

Just open the Ports panel again to get the current URL.

## 🌍 Access From Anywhere

With a public port, you can:
- Access from home, office, coffee shop
- Share with teammates
- Demo your desktop to clients
- No VPN needed (GitHub handles security)

## 🔒 Connection Details

| Property | Value |
|----------|-------|
| URL | `https://<codespace>-6080.app.github.dev` |
| Protocol | HTTPS (encrypted) |
| Authentication | GitHub login required (unless public) |
| NoVNC | Browser-based, no client needed |
| Password | Not required |

## 🚀 Direct Localhost (Advanced)

If you're inside the Codespace and want to skip the browser navigation:

```bash
# Option 1: Open in browser from terminal
python3 -m webbrowser http://localhost:6080

# Option 2: Just use localhost directly
# Browser: http://localhost:6080
```

**Note:** Localhost only works *inside* your Codespace, not from other machines.

## 💡 Tips

- **First time?** Wait 10-15 seconds after starting docker-compose
- **Bookmark it**: Save the github.dev URL as a bookmark
- **Share safely**: Keep it private by default, only share with trusted people
- **Multiple Codespaces**: Each gets its own unique port link

## 🛑 Stop Sharing

To prevent access:
1. Make port "Private" in Ports panel
2. Or stop the container: `docker-compose down`

## ✅ You're All Set!

Your Linux desktop is accessible at:
```
https://<your-codespace-name>-6080.app.github.dev
```

Copy, bookmark, and share it!

---

**Default Behavior:**
- Port is **private** by default (only you can access)
- HTTPS encryption is automatic
- No setup needed
- Works immediately after docker-compose starts
