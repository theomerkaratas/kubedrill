# Raise the open files limit of a service

The service `lfcs-worker` runs out of file descriptors.

- Give it a limit of `4096` open files (`LimitNOFILE`), in a drop-in file in `/etc/systemd/system/lfcs-worker.service.d/`. Don't edit the unit file itself
- Restart the service and check the limit of the running process in `/proc/<pid>/limits`

<details>
<summary>Hint</summary>

`systemctl show lfcs-worker -p MainPID` prints the PID. A drop-in has the same sections as a unit: `[Service]` and then the setting.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /etc/systemd/system/lfcs-worker.service.d
cat > /etc/systemd/system/lfcs-worker.service.d/limits.conf <<'EOF'
[Service]
LimitNOFILE=4096
EOF
systemctl daemon-reload
systemctl restart lfcs-worker
grep 'open files' /proc/$(systemctl show -p MainPID --value lfcs-worker)/limits
```

</details>
