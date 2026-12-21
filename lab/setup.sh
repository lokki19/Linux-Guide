#!/usr/bin/env bash
# Creates the practice environment in ~/lab (safe to re-run).
set -euo pipefail
sudo apt-get update -qq
sudo apt-get install -y -qq tree htop acl nginx curl dnsutils iproute2 procps >/dev/null
sudo service nginx stop >/dev/null 2>&1 || true

L="$HOME/lab"
rm -rf "$L"; mkdir -p "$L"
cat > "$L/deploy.sh" <<'S'
#!/usr/bin/env bash
echo "Deploying..."
S
chmod 644 "$L/deploy.sh"
printf 'INFO start\nERROR disk full\nINFO retry\nERROR timeout\nWARN slow\n' > "$L/app.log"
echo "top-secret" > "$L/secret.txt"; chmod 777 "$L/secret.txt"
echo "Lab ready in $L  →  read lab/README.md, then run: bash lab/check.sh"
