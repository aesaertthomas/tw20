#!/usr/bin/env bash
set -euo pipefail

APP_NAME="twenty-20-20"
BIN_DIR="${HOME}/.local/bin"
SYSTEMD_USER_DIR="${HOME}/.config/systemd/user"

SCRIPT_PATH="${BIN_DIR}/${APP_NAME}.sh"
SERVICE_PATH="${SYSTEMD_USER_DIR}/${APP_NAME}.service"
TIMER_PATH="${SYSTEMD_USER_DIR}/${APP_NAME}.timer"

echo "[1/6] Creating directories..."
mkdir -p "${BIN_DIR}" "${SYSTEMD_USER_DIR}"

echo "[2/6] Writing reminder script to: ${SCRIPT_PATH}"
cat > "${SCRIPT_PATH}" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

zenity --info \
  --title="20-20-20 Reminder" \
  --text="It's been 20 minutes.\n\nLook at something 20 feet away for 20 seconds." \
  --width=320
EOF
chmod +x "${SCRIPT_PATH}"

echo "[3/6] Writing systemd user service to: ${SERVICE_PATH}"
cat > "${SERVICE_PATH}" <<EOF
[Unit]
Description=20-20-20 Zenity reminder

[Service]
Type=oneshot
ExecStart=%h/.local/bin/${APP_NAME}.sh
EOF

echo "[4/6] Writing systemd user timer to: ${TIMER_PATH}"
cat > "${TIMER_PATH}" <<'EOF'
[Unit]
Description=Run 20-20-20 reminder every 20 minutes

[Timer]
OnBootSec=20min
OnUnitActiveSec=20min
AccuracySec=1min
Persistent=true

[Install]
WantedBy=timers.target
EOF

echo "[5/6] Reloading systemd user daemon and enabling timer..."
systemctl --user daemon-reload
systemctl --user enable --now "${APP_NAME}.timer"

echo "[6/6] Done. Verifying timer and next runs..."
echo
systemctl --user status "${APP_NAME}.timer" --no-pager || true
echo
systemctl --user list-timers --all --no-pager | grep -F "${APP_NAME}" || true

cat <<'NOTE'

Notes:
- Test the popup immediately with:
    systemctl --user start twenty-20-20.service

- Stop/disable it with:
    systemctl --user disable --now twenty-20-20.timer

- Remove files with:
    rm ~/.local/bin/twenty-20-20.sh
    rm ~/.config/systemd/user/twenty-20-20.service ~/.config/systemd/user/twenty-20-20.timer
    systemctl --user daemon-reload
NOTE
