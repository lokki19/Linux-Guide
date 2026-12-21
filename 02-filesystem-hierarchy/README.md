# 📂 Module 02 — Filesystem Hierarchy

Everything in Linux is a file, and everything hangs off one root: `/`.

```
/
├── bin  → usr/bin      essential commands (symlink on modern distros)
├── sbin → usr/sbin     admin commands
├── lib  → usr/lib      shared libraries
├── boot                kernel + bootloader
├── etc                 ⚙️  configuration
├── home                👤 user files
├── root                👑 root's home
├── usr                 programs & libraries
├── var                 📜 logs, caches, spools
├── opt                 third-party software
├── srv                 data served by services
├── tmp                 temp files
├── run                 runtime data (tmpfs)
├── proc / sys          virtual: kernel & hardware info
├── dev                 device files
├── mnt / media         mount points
└── data                (only in this guide's Docker setup)
```

> 🔄 **Modern note ("UsrMerge"):** on Ubuntu, Debian, Fedora, RHEL, `/bin`, `/sbin`, `/lib` are symlinks into `/usr`.

### Important directories
| Directory | Description |
|-----------|-------------|
| `/boot` | Kernel, initramfs, GRUB (not relevant in containers) |
| `/usr` | Most installed software and libraries |
| `/var` | Variable data: logs (`/var/log`), caches, mail, DB data |
| `/etc` | System configuration files (text) |

### User & application directories
| Directory | Description |
|-----------|-------------|
| `/home` | User home dirs (`~`) |
| `/root` | Home of the root user |
| `/opt` | Optional third-party software |
| `/srv` | Data for services (web, FTP) |

### Temporary & virtual
| Directory | Description |
|-----------|-------------|
| `/tmp` | Temporary files (may be cleared on reboot; sticky bit set) |
| `/run` | Runtime state (PID files, sockets); lives in RAM |
| `/proc` | Process & kernel info, e.g. `/proc/cpuinfo`, `/proc/<PID>/` |
| `/sys` | Hardware/driver info exposed by kernel |
| `/dev` | Device files: `/dev/null`, `/dev/sda`, `/dev/nvme0n1` |

### Mount points
| Directory | Description |
|-----------|-------------|
| `/mnt` | Manual temporary mounts |
| `/media` | Auto-mounted removable media |
| `/data` | The bind-mounted host folder if you used the Docker setup |

## 🔎 Explore
```bash
ls -l /                 # see the symlinks
tree -L 1 /             # (sudo apt install tree)
cat /etc/os-release     # which distro/version am I on?
cat /proc/meminfo | head
file /bin               # symbolic link to usr/bin
```

<details>
<summary>🧪 <b>Try it</b></summary>

1. Which directory holds nginx logs? → <details><summary>answer</summary>`/var/log/nginx/`</details>
2. Where would you look for the SSH server config? → <details><summary>answer</summary>`/etc/ssh/sshd_config`</details>
3. Which directory lives in RAM? → <details><summary>answer</summary>`/run` (also `/proc`, `/sys` are virtual)</details>

</details>
