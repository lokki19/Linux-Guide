# 📊 Module 08 — Linux System Monitoring

<img src="../assets/demo-systemd.gif" alt="logs demo" width="100%"/>

## Introduction to System Monitoring
Monitoring system resources is essential to ensure optimal performance, detect issues, and troubleshoot problems in Linux. Various tools allow us to monitor CPU, memory, disk usage, network activity, and running processes.

## Index of Commands Covered

### CPU and Memory Monitoring
- `top` – Real-time system monitoring
- `htop` – Interactive process viewer (requires installation)
- `vmstat` – Report system performance statistics
- `free -m` – Show memory usage

### Disk Monitoring
- `df -h` – Check disk space usage
- `du -sh /path` – Show disk usage of a specific directory
- `iostat` – Display CPU and disk I/O statistics

### Network Monitoring
- `ip a` – Show network interface details
- `ss -tulpn` – Listening ports & sockets (replaces `netstat`)
- `ping hostname` – Test network connectivity
- `traceroute hostname` – Show network path to a host
- `dig domain` / `nslookup domain` – DNS resolution details
- `mtr host` – live traceroute + ping

### Log Monitoring
- `journalctl -f` – Live logs (systemd; the modern default)
- `tail -f /var/log/syslog` – Classic text log (Debian/Ubuntu; `/var/log/messages` on RHEL)
- `dmesg | tail` – View kernel logs

## CPU and Memory Monitoring
### Using `top`
To view real-time CPU and memory usage:
```bash
top
```
Press `q` to quit.

### Using `htop`
A user-friendly alternative:
```bash
htop
```
Use arrow keys to navigate and `F9` to kill processes.

### Using `vmstat`
To check CPU, memory, and I/O stats:
```bash
vmstat 1 5  # Update every 1 sec, show 5 updates
```

### Checking Memory Usage
```bash
free -m
```
Shows free and used memory in megabytes.

## Disk Monitoring
### Using `df`
Check available disk space:
```bash
df -h
```
### Using `du`
Find the size of a directory:
```bash
du -sh /var/log
```
### Using `iostat`
Check disk and CPU usage:
```bash
iostat
```

## Network Monitoring
### Checking Network Interfaces
```bash
ip a  # Show IP addresses and interfaces
```
### Viewing Open Ports and Connections
```bash
ss -tulpn       # listening TCP/UDP ports + owning process
ss -s           # socket summary
# netstat -tulnp is deprecated (net-tools) — prefer ss
```
### Testing Connectivity
```bash
ping google.com  # Test internet connection
traceroute google.com  # Trace the path to Google
```
### Checking DNS Resolution
```bash
nslookup example.com
dig +short example.com
```

## Log Monitoring
### Live Monitoring of System Logs
```bash
journalctl -f                      # follow all logs
journalctl -u nginx --since "1 hour ago"
journalctl -p err -b               # errors since this boot
journalctl --disk-usage            # how big are the logs?
tail -f /var/log/syslog            # classic text logs
```
### Checking Kernel Logs
```bash
dmesg | tail
```
## 🆕 Quick Health Check (60 seconds)
```bash
uptime                 # load average vs. CPU count (nproc)
free -h                # available memory, swap usage
df -hT                 # disk full? (and filesystem types)
top -o %CPU            # or: htop
ss -s                  # network summary
journalctl -p err -b | tail
dmesg -T | tail        # kernel messages (OOM killer, disk errors)
```

### Reading `top`
| Field | Meaning |
|-------|---------|
| `load average` | avg runnable tasks (1/5/15 min). > CPU cores = busy |
| `us / sy / id / wa` | user / kernel / idle / **I/O wait** |
| `RES` | real RAM used by a process |
| `avail Mem` | memory actually available (not just "free") |

## 🧰 Modern Tools (optional)
| Tool | Purpose | Install |
|------|---------|---------|
| `btop` | beautiful all-in-one monitor | `sudo apt install btop` |
| `iotop` | per-process disk I/O | `apt install iotop` |
| `nload` / `iftop` | live bandwidth | `apt install nload` |
| `ncdu` | interactive disk-usage browser | `apt install ncdu` |
| `glances` | dashboard w/ web mode | `apt install glances` |
| `sar` (sysstat) | historical CPU/mem/IO | `apt install sysstat` |

<details>
<summary>🧪 <b>Try it</b></summary>

1. Which command shows the biggest folders under `/var`? → <details><summary>answer</summary>`sudo du -h /var --max-depth=1 | sort -hr | head`</details>
2. Server feels slow but CPU idle is high — what column in `top` to check? → <details><summary>answer</summary>`wa` (I/O wait)</details>
3. See logs of last boot's errors → <details><summary>answer</summary>`journalctl -b -1 -p err`</details>

</details>
