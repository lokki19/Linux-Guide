# 🛠️ Set Up a Linux Environment (Windows / macOS / Linux)

Pick **one** option:

| Option | Best for | Effort |
|--------|----------|:------:|
| 🐳 Docker container | quick, disposable, recommended for this course | ⭐ |
| 🪟 **WSL2** (Windows) | real Linux inside Windows, with systemd | ⭐ |
| 🍎 Multipass / Lima / UTM (macOS) | full VM on Apple Silicon | ⭐⭐ |
| 📦 VirtualBox / VMware | full desktop VM | ⭐⭐ |
| ☁️ Cloud VM (AWS/Azure/GCP free tier) | real server, public IP | ⭐⭐ |

---

## 🐳 Option 1 — Docker

**Disposable (start here):**
```bash
docker run -it --rm ubuntu:24.04 bash
```

**Persistent container.** PowerShell on Windows (use `` ` `` for line breaks, and `$env:USERPROFILE` instead of hard-coding a user name):
```powershell
mkdir $env:USERPROFILE\ubuntu-data
docker run -dit `
  --name ubuntu-container --hostname ubuntu-dev `
  --restart unless-stopped --cpus=2 --memory=4g `
  --mount type=bind,source="$env:USERPROFILE\ubuntu-data",target=/data `
  -p 2222:22 -p 8080:80 `
  -e TZ=Asia/Kolkata -e LANG=en_US.UTF-8 `
  ubuntu:24.04 /bin/bash
```

**macOS / Linux:**
```bash
mkdir -p ~/ubuntu-data
docker run -dit \
  --name ubuntu-container --hostname ubuntu-dev \
  --restart unless-stopped --cpus=2 --memory=4g \
  --mount type=bind,source="$HOME/ubuntu-data",target=/data \
  -p 2222:22 -p 8080:80 \
  -e TZ=Asia/Kolkata -e LANG=en_US.UTF-8 \
  ubuntu:24.04 /bin/bash
```

Then enter it any time:
```bash
docker exec -it ubuntu-container bash
```

> ⚠️ Mounting `/var/run/docker.sock` into a container (shown in older versions of this guide) gives it **root-equivalent control of your host**. Only do it if you truly need Docker-in-Docker.
>
> ℹ️ Containers have no systemd by default, so `systemctl` won't work. For the systemd modules use **WSL2** or a VM.

| Flag | Meaning |
|------|---------|
| `-dit` | detached, interactive, with a TTY |
| `--name` / `--hostname` | container name / hostname inside |
| `--restart unless-stopped` | auto-restart unless you stop it |
| `--cpus` / `--memory` | resource limits |
| `--mount type=bind` | share a host folder at `/data` |
| `-p host:container` | publish a port |
| `-e` | environment variable |

---

## 🪟 Option 2 — WSL2 (recommended on Windows)

```powershell
wsl --install -d Ubuntu-24.04     # run in admin PowerShell, then reboot
wsl --list --online               # see other distros
```
Enable systemd (usually on by default in new installs). If `systemctl` fails, add to `/etc/wsl.conf`:
```ini
[boot]
systemd=true
```
then `wsl --shutdown` and reopen.

---

## 🍎 Option 3 — macOS
```bash
brew install multipass
multipass launch 24.04 --name linux-lab
multipass shell linux-lab
```
