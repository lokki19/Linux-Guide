# 🧱 Core Components of a Linux Machine

```plaintext
+----------------------------------------------------+
| User Applications (Vim, Docker, Nginx, browsers)   |
+----------------------------------------------------+
| Shell (Bash, Zsh, Fish)                            |
+----------------------------------------------------+
| System Libraries (glibc, musl, OpenSSL)            |
+----------------------------------------------------+
| System Utilities (ls, grep, systemctl)             |
+----------------------------------------------------+
| Linux Kernel (Process, Memory, FS, Network)        |
+----------------------------------------------------+
| Hardware (CPU, RAM, Disk, Network, Peripherals)    |
+----------------------------------------------------+
```

<details open>
<summary><b>(a) Hardware</b></summary>

Physical components — CPU, RAM, disks, NICs. The OS talks to them through **device drivers**.
</details>

<details>
<summary><b>(b) Kernel — the core</b></summary>

- **Process management** – scheduling, multitasking
- **Memory management** – RAM allocation, virtual memory, swap
- **Device drivers** – hardware ↔ software bridge
- **Filesystem management** – ext4, XFS, Btrfs…
- **Networking** – TCP/IP stack, firewall (netfilter/nftables)
- Modern extras: **cgroups & namespaces** (the basis of containers), **eBPF** (observability/networking)

Check yours: `uname -r`
</details>

<details>
<summary><b>(c) Init system / systemd</b></summary>

The first process (PID 1). On nearly all major distros it is **systemd**, which starts services, mounts filesystems and collects logs (`journald`). Alpine uses OpenRC.
</details>

<details>
<summary><b>(d) Shell</b></summary>

A command interpreter that turns your commands into system calls. Examples: **Bash** (default on most), **Zsh**, **Fish**, Dash, Ksh. Check yours: `echo $SHELL`
</details>

<details>
<summary><b>(e) User applications</b></summary>

Browsers, editors, DevOps tools. They use the kernel via **system calls** (see them with `strace ls`).
</details>
