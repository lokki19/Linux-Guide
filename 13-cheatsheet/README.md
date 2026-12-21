# 📋 Linux Cheat Sheet

| Task | Command |
|------|---------|
| Who/where am I | `whoami` · `hostname` · `pwd` · `uname -r` · `cat /etc/os-release` |
| List / navigate | `ls -lah` · `cd -` · `tree -L 2` |
| Find files / text | `find . -name "*.log"` · `grep -rn "text" .` |
| Copy / move / delete | `cp -r` · `mv` · `rm -r` |
| View files | `less` · `head` · `tail -f` |
| Permissions | `chmod 755 f` · `chown u:g f` · `ls -l` |
| Users | `useradd -m u` · `passwd u` · `usermod -aG sudo u` · `id` |
| Packages (Debian) | `sudo apt update && sudo apt upgrade` · `apt install x` |
| Packages (RHEL) | `sudo dnf upgrade` · `dnf install x` |
| Processes | `ps aux` · `top`/`htop` · `kill PID` · `pkill name` |
| Services | `systemctl status\|start\|stop\|restart\|enable --now x` |
| Logs | `journalctl -u x -f` · `journalctl -p err -b` · `dmesg -T` |
| Memory / CPU | `free -h` · `uptime` · `vmstat 1 5` |
| Disk | `df -hT` · `du -sh *` · `lsblk -f` · `findmnt` |
| Network | `ip -br a` · `ip route` · `ss -tulpn` · `dig x` · `curl -I url` |
| Firewall | `ufw status` · `firewall-cmd --list-all` · `nft list ruleset` |
| SSH | `ssh-keygen -t ed25519` · `ssh-copy-id` · `ssh -J` |
| Archive | `tar -czvf a.tgz dir` · `tar -xzvf a.tgz` |
| Edit | `nano f` · `vim f` (`:wq`, `:q!`) |
| Schedule | `crontab -e` · `systemctl list-timers` |
| Help | `man cmd` · `cmd --help` · `tldr cmd` |

### 🆘 Stuck in vim?
`Esc` → `:q!` → `Enter`

### 🆘 Terminal shortcuts
`Ctrl+C` stop · `Ctrl+Z` suspend · `Ctrl+D` exit/EOF · `Ctrl+R` history search · `Ctrl+L` clear · `Tab` autocomplete
