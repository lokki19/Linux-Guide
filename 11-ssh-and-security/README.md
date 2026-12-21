# 🛡️ Module 11 — SSH & Linux Security Basics

## 🔑 SSH with keys (ed25519)
```bash
ssh-keygen -t ed25519 -C "me@laptop"          # creates ~/.ssh/id_ed25519(.pub)
ssh-copy-id user@server                       # install public key
ssh user@server
ssh -p 2222 user@localhost                    # e.g. the Docker container from Module 01
scp file.txt user@server:/tmp/                # copy
rsync -avz --progress dir/ user@server:/backup/dir/
```

### `~/.ssh/config` — shortcuts
```
Host prod
    HostName 203.0.113.10
    User deploy
    IdentityFile ~/.ssh/id_ed25519
```
Now just: `ssh prod`

### Tunnels
```bash
ssh -L 8080:localhost:80 user@server          # local port forward
ssh -J bastion user@private-host              # jump host
```

## 🔒 Harden `sshd`
Edit `/etc/ssh/sshd_config` (or a file in `/etc/ssh/sshd_config.d/`):
```
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
```
```bash
sudo sshd -t && sudo systemctl reload ssh      # service is `sshd` on RHEL
```
> ⚠️ Keep a second session open while testing so you can't lock yourself out.

## 🧱 Firewall essentials
See [Module 09](../09-networking/) — open only what you need (`22`, `80`, `443`).

## 🔄 Updates
```bash
sudo apt update && sudo apt upgrade -y         # Debian/Ubuntu
sudo dnf upgrade --refresh -y                  # RHEL family
sudo apt install unattended-upgrades           # automatic security patches
[ -f /var/run/reboot-required ] && echo "reboot needed"
```

## 🕵️ Quick audit
```bash
sudo ss -tulpn                  # what's exposed?
last -a | head                  # recent logins
sudo journalctl -u ssh --since today | grep -i "failed"
sudo find / -perm -4000 -type f 2>/dev/null     # SUID files
sudo apt install fail2ban       # ban brute-force IPs
```

## 🛑 Extra layers
| Layer | Tool |
|-------|------|
| Mandatory access control | **AppArmor** (Ubuntu/Debian), **SELinux** (RHEL/Fedora) — `getenforce`, `aa-status` |
| Brute-force defence | `fail2ban` |
| Audit | `auditd` |
| Secrets | never commit keys; `chmod 600` |

<details>
<summary>🧪 <b>Try it</b></summary>

1. Why disable password login? → <details><summary>answer</summary>Stops brute-force/credential-stuffing; keys can't be guessed.</details>
2. Permissions for a private key? → <details><summary>answer</summary>`600` (and `~/.ssh` = `700`).</details>
3. Reach a private host through a bastion in one command → <details><summary>answer</summary>`ssh -J bastion user@private`</details>

</details>
