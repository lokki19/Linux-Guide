# 🐧 Linux Distributions

A **distribution (distro)** = Linux kernel + system tools + package manager + defaults.

| Family | Distro | Best for | Package mgr |
|--------|--------|----------|-------------|
| Debian | **Ubuntu** (LTS every 2 yrs: 24.04, 26.04) | beginners, cloud, servers | `apt` |
| Debian | **Debian** (13 "Trixie") | rock-solid stability, base of many distros | `apt` |
| Debian | **Kali / Parrot** | security testing | `apt` |
| Red Hat | **RHEL 10** | enterprise (paid support) | `dnf` |
| Red Hat | **AlmaLinux / Rocky Linux** | free RHEL-compatible servers (replace old CentOS Linux) | `dnf` |
| Red Hat | **CentOS Stream** | upstream preview of RHEL | `dnf` |
| Red Hat | **Fedora** | latest features, desktop/dev | `dnf` |
| Independent | **Arch Linux** (+ Manjaro, EndeavourOS) | rolling release, DIY | `pacman` |
| Independent | **openSUSE** (Leap / Tumbleweed) | YaST tools, rolling or stable | `zypper` |
| Independent | **Alpine Linux** | tiny containers (musl + `apk`) | `apk` |
| Independent | **NixOS** | declarative, reproducible systems | `nix` |

> ⚠️ **CentOS Linux** reached end-of-life in 2024 (CentOS 7 in June 2024). Use AlmaLinux, Rocky Linux or CentOS Stream.

### 🤔 Which should I pick?

<details>
<summary><b>Click for a quick decision guide</b></summary>

- Just learning / cloud servers → **Ubuntu LTS**
- Want to understand enterprise/RHEL jobs → **AlmaLinux / Rocky**
- Containers, tiny images → **Alpine** (or `debian-slim`)
- Latest software on desktop → **Fedora**
- Learn Linux internals the hard way → **Arch**

</details>

### 🔗 References
- Kernel source: <https://git.kernel.org/>
- GitHub mirror: <https://github.com/torvalds/linux>
- Compare distros: <https://distrowatch.com/>
