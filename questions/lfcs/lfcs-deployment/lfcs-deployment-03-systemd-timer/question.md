# Schedule a job with a systemd timer

Run `/opt/lfcs/cleanup.sh` every day at 03:30.

- Create the service `lfcs-cleanup.service`: type `oneshot`, running the script
- Create the timer `lfcs-cleanup.timer`: every day at 03:30, and `Persistent=true` so that a missed run happens at the next boot
- Enable and start the timer, and run the service once by hand to test it

<details>
<summary>Hint</summary>

`systemctl list-timers` shows when a timer fires next. The timer needs an `[Install]` section with `WantedBy=timers.target`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/systemd/system/lfcs-cleanup.service <<'EOF'
[Unit]
Description=Clean up

[Service]
Type=oneshot
ExecStart=/opt/lfcs/cleanup.sh
EOF
cat > /etc/systemd/system/lfcs-cleanup.timer <<'EOF'
[Unit]
Description=Clean up every day

[Timer]
OnCalendar=*-*-* 03:30:00
Persistent=true

[Install]
WantedBy=timers.target
EOF
systemctl daemon-reload
systemctl enable --now lfcs-cleanup.timer
systemctl start lfcs-cleanup.service
systemctl list-timers lfcs-cleanup.timer
```

</details>
