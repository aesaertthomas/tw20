# 20-20-20 Reminder (Zenity + systemd)

This is a small Linux utility that shows a reminder for the **20-20-20 eye rule**.

Every 20 minutes, a popup appears reminding you to:
- look at something approximately 20 feet away
- for about 20 seconds

I made this for my own eye health while spending long hours at a screen.  
I am sharing it publicly in case it is useful to someone else.

---

## What it does

- Displays a simple popup using **Zenity**
- Runs in the background using **systemd user services**
- Starts automatically when you log in
- Does not rely on cron or long-running shell loops

There are no plans to expand this beyond its current scope.

---

## Requirements

- Linux desktop environment
- `systemd` (user services enabled)
- `zenity`

On Debian/Ubuntu:

```bash
sudo apt install zenity
```

---

## Installation

Clone the repository and run the installer script:
```
git clone https://github.com/aesaertthomas/tw20.git
cd twenty-20-20
chmod +x install_tw20.sh
./install_tw20.sh
```

After installation, the reminder will run automatically and display a popup every 20 minutes.

--- 

## Test the reminder

To trigger the popup immediately:
```bash
systemctl --user start twenty-20-20.service
```

---
## Stopping or removing it

Disable the timer:
```bash
systemctl --user disable --now twenty-20-20.timer
```

Remove all installed files:
```bash
rm ~/.local/bin/twenty-20-20.sh
rm ~/.config/systemd/user/twenty-20-20.service
rm ~/.config/systemd/user/twenty-20-20.timer
systemctl --user daemon-reload
```


# Notes

This is intentionally simple and minimal.
If you want to modify it for your own use, feel free to do so.

If it helps you, I am glad.
If not, that is also fine.


_btw if you clone or fork it you are forced to mention me. Thx. (especially you arthur)_
