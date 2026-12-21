# 🧪 Real Linux Labs

Practice on a **real** Linux machine (GitHub Codespaces, Docker, WSL2 or a VM).

## Start
**Codespaces:** click *Code → Codespaces → Create* — the lab is set up automatically.
**Anywhere else (Ubuntu/Debian):**
```bash
bash lab/setup.sh
```

## Missions (work inside `~/lab`)
| # | Mission | Module |
|---|---------|--------|
| 1 | Create directory `reports` | [04](../04-file-management/) |
| 2 | Put only the `ERROR` lines of `app.log` into `reports/errors.txt` | [04](../04-file-management/) |
| 3 | Make `deploy.sh` executable | [06](../06-file-permissions/) |
| 4 | Fix `secret.txt` — it's 777! Set owner-only `600` | [06](../06-file-permissions/) |
| 5 | Start a background `sleep 600` | [07](../07-process-management/) |
| 6 | Start nginx; confirm it listens on port 80 | [07](../07-process-management/) / [09](../09-networking/) |
| 7 | Create user `student` with a home dir | [03](../03-user-management/) |
| 8 | Create `backup.tgz` containing `deploy.sh` | [04](../04-file-management/) |

## Check yourself
```bash
bash lab/check.sh
```
No peeking? Expand for solutions 👇

<details>
<summary>Solutions</summary>

```bash
cd ~/lab
mkdir reports
grep ERROR app.log > reports/errors.txt
chmod +x deploy.sh
chmod 600 secret.txt
sleep 600 &
sudo service nginx start      # (systemctl start nginx on a systemd machine)
sudo useradd -m student
tar -czf backup.tgz deploy.sh
```
</details>
