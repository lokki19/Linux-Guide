#!/usr/bin/env bash
# Checks your progress on the real-Linux missions. Run as often as you like.
L="$HOME/lab"; pass=0; total=0
ok(){ total=$((total+1)); if eval "$2"; then pass=$((pass+1)); echo "✅ $1"; else echo "⬜ $1"; fi; }

ok "1  Create directory ~/lab/reports"                       '[ -d "$L/reports" ]'
ok "2  Create ~/lab/reports/errors.txt with only the ERROR lines of app.log" '[ -f "$L/reports/errors.txt" ] && [ "$(grep -c ERROR "$L/reports/errors.txt")" = 2 ] && ! grep -qv ERROR "$L/reports/errors.txt"'
ok "3  Make deploy.sh executable (owner can run it)"         '[ -x "$L/deploy.sh" ]'
ok "4  Fix secret.txt: owner-only read/write (600)"          '[ "$(stat -c %a "$L/secret.txt" 2>/dev/null)" = 600 ]'
ok "5  Run a background 'sleep 600' process"                 'pgrep -x sleep >/dev/null'
ok "6  Start nginx and see it listening on :80"              'ss -tln 2>/dev/null | grep -q ":80 "'
ok "7  Create a user 'student' with a home directory"        'id student >/dev/null 2>&1 && [ -d /home/student ]'
ok "8  Create ~/lab/backup.tgz containing deploy.sh"         'tar -tzf "$L/backup.tgz" 2>/dev/null | grep -q deploy.sh'

echo; echo "Score: $pass / $total"
[ "$pass" = "$total" ] && echo "🏆 All missions complete — great work!"
