<div align="center">

<img src="assets/hero.svg" alt="Ultimate Linux Guide" width="100%"/>

[![Typing SVG](https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=22&pause=1000&color=36BCF7&center=true&vCenter=true&width=700&lines=Learn+Linux+by+doing%2C+not+just+reading;12+hands-on+modules+%7C+copy-paste+commands;Updated+for+modern+Linux+(systemd%2C+ip%2C+ss%2C+nftables);Runs+in+a+Docker+container+%E2%80%94+zero+risk)](https://git.io/typing-svg)

![Modules](https://img.shields.io/badge/modules-12-blue?style=for-the-badge)
![Level](https://img.shields.io/badge/level-beginner→DevOps-success?style=for-the-badge)
![Distros](https://img.shields.io/badge/Ubuntu%20%7C%20Debian%20%7C%20Fedora%20%7C%20RHEL-orange?style=for-the-badge&logo=linux&logoColor=white)
![Updated](https://img.shields.io/badge/updated-Dec%202026-lightgrey?style=for-the-badge)

**Revision notes for the YouTube course by [Abhishek Veeramalla](https://www.youtube.com/@AbhishekVeeramalla)** (`iam-veeramalla` on GitHub) — modernised and extended.

</div>

---

## 🧭 Pick Your Path

> Click a path to expand it — then follow the modules in order.

<details>
<summary><b>🌱 I'm brand new to Linux</b></summary>

1. [Getting Started](01-getting-started/) — what Linux is, distros, set up a safe sandbox
2. [Filesystem Hierarchy](02-filesystem-hierarchy/) — where everything lives
3. [File Management](04-file-management/) — move around and manage files
4. [Vim Editor](05-vim-editor/) — edit files without a mouse
5. [Cheat Sheet](13-cheatsheet/) — keep it open in a tab

</details>

<details>
<summary><b>🛠️ I want to be a sysadmin / DevOps engineer</b></summary>

[Users](03-user-management/) → [Permissions](06-file-permissions/) → [Processes & systemd](07-process-management/) → [Monitoring](08-system-monitoring/) → [Networking](09-networking/) → [Disks & LVM](10-disk-and-storage/) → [SSH & Security](11-ssh-and-security/) → [Shell Scripting](12-shell-scripting/)

</details>

<details>
<summary><b>⏱️ I have a job interview tomorrow</b></summary>

Read the [Cheat Sheet](13-cheatsheet/), then do the 🧪 **Quick Quiz** at the bottom of every module's *Try it* section. Focus on: permissions (`chmod`/SUID), `ps`/`kill`/`systemctl`, `ss`, `df`/`lsblk`/LVM, `journalctl`.

</details>

---

## 🎮 Learn Interactively — Pick How You Want to Play

<div align="center">

[![Open Interactive Site](https://img.shields.io/badge/▶_Play_in_Browser-Terminal_%2B_Quiz-2ea44f?style=for-the-badge)](https://YOUR-USERNAME.github.io/ultimate-linux-guide/)
[![Open in GitHub Codespaces](https://img.shields.io/badge/Open_in-Codespaces_(real_Linux)-181717?style=for-the-badge&logo=github)](https://codespaces.new/YOUR-USERNAME/ultimate-linux-guide)
[![Play with Docker](https://img.shields.io/badge/Run_with-Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)](#-start-in-60-seconds-no-install-risk)

</div>

| Mode | What you get | Setup |
|------|--------------|:-----:|
| 🌐 **[Interactive site](docs/index.html)** | Simulated terminal with **7 missions**, 10-question **quiz**, searchable **cheat sheet**, saved **progress** | none |
| ☁️ **Codespaces** | A **real** Ubuntu terminal in your browser, pre-loaded with the [labs](lab/) + auto-checker (`bash lab/check.sh`) | 1 click |
| 🐳 **Docker / WSL2** | Same labs on your own machine (`bash lab/setup.sh`) | 2 min |
| 📖 **Read the modules** | Notes, GIF demos, and 🧪 click-to-reveal quizzes | none |

> Replace `YOUR-USERNAME` in the links above with your GitHub username after you push (repo name `ultimate-linux-guide`).

---

## 🗺️ Course Map

| # | Module | You'll learn | Demo |
|---|--------|--------------|:----:|
| 01 | [🚀 Getting Started](01-getting-started/) | Linux vs Windows, architecture, distros, sandbox setup, `apt`/`dnf` | |
| 02 | [📂 Filesystem Hierarchy](02-filesystem-hierarchy/) | `/etc`, `/var`, `/usr`, `/proc`… what each does | |
| 03 | [👥 User Management](03-user-management/) | users, groups, `sudo`, password policy | |
| 04 | [🗂️ File Management](04-file-management/) | `ls`, `cp`, `mv`, `find`, `grep`, redirection, pipes | ▶️ |
| 05 | [✍️ Vim Editor](05-vim-editor/) | modes, motions, search/replace, splits | |
| 06 | [🔐 File Permissions](06-file-permissions/) | `chmod`, `chown`, SUID/SGID/sticky, `umask` | ▶️ |
| 07 | [⚙️ Process Management](07-process-management/) | `ps`, `kill`, jobs, `nice`, **systemd** | ▶️ |
| 08 | [📊 System Monitoring](08-system-monitoring/) | `top`/`htop`, `free`, `df`, `journalctl` | ▶️ |
| 09 | [🌐 Networking](09-networking/) | `ip`, `ss`, `dig`, `curl`, firewall | ▶️ |
| 10 | [💾 Disk & Storage](10-disk-and-storage/) | `lsblk`, `fdisk`, `mkfs`, `mount`, **LVM**, swap | ▶️ |
| 11 | [🛡️ SSH & Security](11-ssh-and-security/) | keys, `sshd` hardening, `ufw`/`firewalld`, updates | 🆕 |
| 12 | [📜 Shell Scripting](12-shell-scripting/) | variables, loops, `grep`/`awk`/`sed`, cron & timers | 🆕 |
| 13 | [📋 Cheat Sheet](13-cheatsheet/) | one-page command reference | 🆕 |
| 🧪 | [Real Linux Labs](lab/) | 8 auto-checked missions on a real machine | 🆕 |
| 🎮 | [Interactive site](docs/index.html) | terminal sim, quiz, progress tracker | 🆕 |

---

## 🎬 See It In Action

Real GIF recordings of terminal sessions — they loop automatically.

<table>
<tr>
<td width="50%"><b>🗂️ Files</b><br/><img src="assets/demo-files.gif" alt="file management demo"/></td>
<td width="50%"><b>🔐 Permissions</b><br/><img src="assets/demo-permissions.gif" alt="permissions demo"/></td>
</tr>
<tr>
<td><b>⚙️ Processes</b><br/><img src="assets/demo-process.gif" alt="process demo"/></td>
<td><b>🌐 Networking</b><br/><img src="assets/demo-network.gif" alt="network demo"/></td>
</tr>
<tr>
<td><b>💾 Disks</b><br/><img src="assets/demo-disk.gif" alt="disk demo"/></td>
<td><b>🧩 systemd & logs</b><br/><img src="assets/demo-systemd.gif" alt="systemd demo"/></td>
</tr>
</table>

---

## ⚡ Start in 60 Seconds (no install risk)

```bash
docker run -it --rm ubuntu:24.04 bash      # throw-away Linux. Exit = it's gone
```

Need persistence, WSL2, or a VM? See [Setup guide](01-getting-started/04-setup.md).

---

## 🧱 How Linux Fits Together

```mermaid
flowchart TD
    A[👤 You] --> B[🐚 Shell: bash / zsh / fish]
    B --> C[🧰 Utilities: ls, grep, systemctl]
    C --> D[📚 Libraries: glibc, OpenSSL]
    D --> E[🧠 Kernel: processes · memory · FS · network]
    E --> F[🖥️ Hardware: CPU · RAM · disk · NIC]
```

## 🔄 Modern Replacements (what changed)

| Old habit | Use now | Why |
|-----------|---------|-----|
| `ifconfig` | `ip addr` / `ip -br a` | `net-tools` is deprecated |
| `netstat` | `ss` | faster, maintained |
| `route` | `ip route` | part of `iproute2` |
| `service x start` | `systemctl start x` | systemd |
| `/var/log/syslog` | `journalctl` | structured journald logs |
| `yum` | `dnf` | RHEL 8+ |
| `iptables` | `nft` / `ufw` / `firewalld` | nftables is the modern backend |
| CentOS | AlmaLinux / Rocky / CentOS Stream | CentOS Linux ended in 2024 |
| `vi` only | `vim` / `nvim` | richer features |
| password SSH | SSH keys (`ed25519`) | far more secure |

---

## 🧪 How to Use This Repo

- 🎯 Finish all **7 browser missions** and **8 real-Linux lab missions**.
- ▶️ **Run every command** in your sandbox — typing beats reading.
- 📂 Each module has an **Index**, **Examples**, and a collapsible **🧪 Try it** challenge with hidden answers.
- ⚠️ Commands marked **⚠️** are destructive — use a container/VM.
- ⭐ Star the repo if it helps, and PRs are welcome.

<div align="center">

**Made with ❤️ for Linux learners · Happy hacking! 🐧**

</div>
