# 🌐 Module 09 — Networking Commands

<img src="../assets/demo-network.gif" alt="network demo" width="100%"/>

## Essential commands
| # | Command | Purpose |
|---|---------|---------|
| 1 | `ping -c 4 google.com` | Reachability & latency |
| 2 | `ip a` / `ip -br a` | IP addresses (replaces `ifconfig`) |
| 3 | `ip route` | Routing table / default gateway (replaces `route`) |
| 4 | `ss -tulpn` | Listening ports (replaces `netstat`) |
| 5 | `curl https://example.com` | HTTP requests |
| 6 | `wget https://example.com/file.zip` | Download files |
| 7 | `dig example.com` / `nslookup` | DNS lookup |
| 8 | `traceroute host` / `mtr host` | Path to a host |
| 9 | `hostname -I` | My IPs |
| 10 | `nc -zv host 443` | Is a port open? |

> ⚠️ `ifconfig`, `netstat`, `route`, `arp` come from the deprecated **net-tools** package and aren't installed by default anymore.

## 🔧 `ip` cheat-sheet
```bash
ip -br a                          # brief address list
ip link                           # NIC state (UP/DOWN, MAC)
sudo ip link set eth0 up
sudo ip addr add 192.168.1.50/24 dev eth0     # temporary
ip route get 8.8.8.8              # which route is used?
ip neigh                          # ARP table
```

## 📡 curl power-moves
```bash
curl -I https://example.com               # headers only
curl -sS -o /dev/null -w "%{http_code} %{time_total}s\n" https://example.com
curl -X POST -H "Content-Type: application/json" -d '{"a":1}' https://httpbin.org/post
curl -L -O https://example.com/file.tgz   # follow redirects, keep name
```

## 🧭 DNS
```bash
dig +short A example.com
dig @1.1.1.1 example.com MX
resolvectl status                 # systemd-resolved DNS settings
cat /etc/resolv.conf
```

## ⚙️ Configuring network persistently
| Distro | Tool |
|--------|------|
| Ubuntu server | **Netplan** → `/etc/netplan/*.yaml` → `sudo netplan apply` |
| Desktop / RHEL / Fedora | **NetworkManager** → `nmcli`, `nmtui` |
| Debian minimal | `systemd-networkd` or `/etc/network/interfaces` |

```bash
nmcli device status
nmcli connection show
sudo nmcli con mod "Wired" ipv4.method manual ipv4.addresses 192.168.1.50/24 ipv4.gateway 192.168.1.1
```

## 🔥 Firewall
```bash
# Ubuntu / Debian — ufw
sudo ufw allow 22/tcp && sudo ufw allow 80,443/tcp
sudo ufw enable && sudo ufw status verbose

# RHEL / Fedora / Alma — firewalld
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload && sudo firewall-cmd --list-all
```
Under the hood both use **nftables** (`sudo nft list ruleset`) — the successor of `iptables`.

## 🩺 Troubleshooting flow
```mermaid
flowchart LR
  A[Can't reach site] --> B{ping 8.8.8.8?}
  B -- no --> C[Check ip a / ip route / cable / Wi-Fi]
  B -- yes --> D{ping google.com?}
  D -- no --> E[DNS: dig / resolvectl]
  D -- yes --> F{curl -I works?}
  F -- no --> G[Firewall / service: ss -tulpn, ufw status]
  F -- yes --> H[✅ App-level issue]
```

<details>
<summary>🧪 <b>Try it</b></summary>

1. Which process listens on port 22? → <details><summary>answer</summary>`sudo ss -tulpn | grep :22`</details>
2. Show only your default gateway → <details><summary>answer</summary>`ip route | grep default`</details>
3. Check if remote port 443 is open → <details><summary>answer</summary>`nc -zv example.com 443`</details>

</details>
