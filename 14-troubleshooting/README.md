# 🚨 Module 14 — Troubleshooting Playbook

Real sysadmin work is *fixing broken things*. Use this method every time:

```mermaid
flowchart LR
  A[1 Reproduce] --> B[2 Read the logs]
  B --> C[3 Form a hypothesis]
  C --> D[4 Change ONE thing]
  D --> E{Fixed?}
  E -- no --> B
  E -- yes --> F[5 Document it]
```

## 🔦 Symptom → First command

| Symptom | Start with | Then |
|---------|-----------|------|
| Service won't start | `systemctl status x` | `journalctl -xeu x` |
| Website down | `curl -I localhost` | `ss -tulpn`, `nginx -t`, firewall |
| Server slow | `uptime`, `top` | `free -h`, `iostat`, `dmesg -T` |
| "No space left on device" | `df -h` | `df -i`, `du -sh /* \| sort -h`, `lsof +L1` |
| "Permission denied" | `ls -l`, `namei -l path` | `id`, SELinux/AppArmor logs |
| Can't SSH in | `ssh -v user@host` | key perms (600), `sshd -t`, firewall |
| Can't resolve names | `dig example.com` | `resolvectl status`, `/etc/resolv.conf` |
| Won't boot to normal mode | boot rescue / `journalctl -b -1` | check `/etc/fstab`, `fsck` |
| Process eats memory | `ps aux --sort=-%mem \| head` | `dmesg \| grep -i oom` |

## 🧩 Scenarios — try before you peek!

<details>
<summary><b>1️⃣ nginx fails to start after a config change</b></summary>

**Symptom:** `systemctl start nginx` → *Job failed*.

<details><summary>👀 Solution</summary>

```bash
sudo nginx -t                    # shows file:line of the syntax error
journalctl -xeu nginx | tail
# fix the typo, then
sudo nginx -t && sudo systemctl restart nginx
```
**Lesson:** always test configs (`nginx -t`, `sshd -t`, `visudo -c`) before restarting.
</details>
</details>

<details>
<summary><b>2️⃣ "No space left on device" but <code>df -h</code> shows free space</b></summary>

<details><summary>👀 Solution</summary>

```bash
df -i                       # inodes at 100%?
sudo find /var -xdev -type f | cut -d/ -f1-4 | sort | uniq -c | sort -nr | head   # who has millions of files?
```
Clean up the tiny-file culprit (old sessions, mail queue, cache). **Lesson:** space and inodes are separate limits.
</details>
</details>

<details>
<summary><b>3️⃣ Disk is 100% full, but you deleted the big log</b></summary>

<details><summary>👀 Solution</summary>

A running process still holds the deleted file open.
```bash
sudo lsof +L1                    # deleted-but-open files
sudo systemctl restart <service> # or: truncate it:  : > /proc/<PID>/fd/<N>
```
**Lesson:** rotate with `logrotate`; truncate (`: > file`) instead of `rm` for live logs.
</details>
</details>

<details>
<summary><b>4️⃣ "Permission denied" even though the file is 777</b></summary>

<details><summary>👀 Solution</summary>

One **parent directory** lacks the `x` bit.
```bash
namei -l /path/to/file           # shows perms of every component
```
Also check SELinux (`ls -Z`, `ausearch -m avc -ts recent`) on RHEL-family systems.
</details>
</details>

<details>
<summary><b>5️⃣ Server is slow but CPU is idle</b></summary>

<details><summary>👀 Solution</summary>

```bash
top           # high 'wa' = waiting on disk I/O
iostat -x 1   # %util near 100 on a device
free -h       # heavy swap use = RAM shortage
```
Find the noisy process with `iotop`. **Lesson:** load average counts waiting processes, not only CPU use.
</details>
</details>

<details>
<summary><b>6️⃣ Locked out after editing <code>sshd_config</code></b></summary>

<details><summary>👀 Solution</summary>

Prevention: keep your current session open, run `sudo sshd -t`, then `sudo systemctl reload ssh` and test from a **second** terminal.
Recovery: use the cloud console / serial console / rescue mode and revert the file.
</details>
</details>

## 🧰 Log locations

| What | Where |
|------|-------|
| Everything (systemd) | `journalctl` |
| Auth / sudo / SSH | `journalctl -u ssh` · `/var/log/auth.log` (Debian) · `/var/log/secure` (RHEL) |
| Kernel | `dmesg -T`, `journalctl -k` |
| nginx | `/var/log/nginx/error.log` |
| Package changes | `/var/log/apt/history.log` · `dnf history` |
