# 📜 Module 12 — Shell Scripting & Automation

## Your first script
```bash
#!/usr/bin/env bash
set -euo pipefail          # stop on errors, unset vars, failed pipes

name="${1:-World}"
echo "Hello, $name! Today is $(date +%F)"
```
```bash
chmod +x hello.sh && ./hello.sh Linux
```

## Building blocks
```bash
# variables & command substitution
today=$(date +%F); echo "$today"

# conditionals
if [[ -f /etc/os-release ]]; then echo "exists"; elif [[ -d /etc ]]; then echo "dir"; else echo "nope"; fi

# loops
for f in *.log; do gzip "$f"; done
for i in {1..5}; do echo "$i"; done
while read -r line; do echo "$line"; done < file.txt

# functions
backup() { tar -czf "backup-$(date +%F).tgz" "$1"; }
backup /etc

# exit status
cmd || echo "failed"      # run if cmd fails
cmd && echo "worked"
echo $?                   # last exit code
```
> 💡 Always **quote variables**: `"$var"`. Lint with `shellcheck script.sh`.

## 🔧 Text-processing trio
```bash
grep -E "ERROR|WARN" app.log
awk '{print $1, $9}' access.log                 # columns
awk '{c[$1]++} END{for(i in c) print c[i], i}' access.log | sort -nr | head
sed -i 's/old/new/g' file.txt                   # in-place replace
cut -d: -f1 /etc/passwd                         # usernames
sort | uniq -c ; wc -l ; tr 'a-z' 'A-Z'
jq '.items[].name' data.json                    # JSON (apt install jq)
```

## ⏰ Scheduling
### cron
```bash
crontab -e
# ┌ min ┌ hour ┌ day ┌ month ┌ weekday
  30    2      *     *       1-5    /opt/backup.sh >> /var/log/backup.log 2>&1
```
### systemd timers (modern alternative)
`/etc/systemd/system/backup.service`
```ini
[Service]
Type=oneshot
ExecStart=/opt/backup.sh
```
`/etc/systemd/system/backup.timer`
```ini
[Timer]
OnCalendar=*-*-* 02:30:00
Persistent=true
[Install]
WantedBy=timers.target
```
```bash
sudo systemctl daemon-reload && sudo systemctl enable --now backup.timer
systemctl list-timers
```

## 🐚 Quality-of-life
```bash
alias ll='ls -lah'        # put in ~/.bashrc, then: source ~/.bashrc
history | grep ssh ; Ctrl+r   # reverse search
!!                         # repeat last command   (sudo !!)
echo $PATH ; export EDITOR=vim
```

<details>
<summary>🧪 <b>Try it</b></summary>

1. Write a script that prints how many users have `/bin/bash` →
<details><summary>answer</summary>

```bash
grep -c '/bin/bash$' /etc/passwd
```
</details>

2. Top 5 IPs in an nginx log → <details><summary>answer</summary>`awk '{print $1}' access.log | sort | uniq -c | sort -nr | head -5`</details>
3. Cron expression for every 15 minutes → <details><summary>answer</summary>`*/15 * * * *`</details>

</details>
