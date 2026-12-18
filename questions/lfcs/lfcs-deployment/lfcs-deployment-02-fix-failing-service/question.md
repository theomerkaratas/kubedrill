# Find out why a service does not start

The service `lfcs-ticker` writes a line to `/var/log/lfcs-tick.log` every few seconds. It does not start.

- Find out why, and fix the unit file `/etc/systemd/system/lfcs-ticker.service`
- Start the service, and enable it so that it starts at boot

<details>
<summary>Hint</summary>

The program the unit starts is `/opt/lfcs/tick.sh`.

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl status lfcs-ticker          # status=203/EXEC: the file in ExecStart does not exist
journalctl -u lfcs-ticker --no-pager | tail
sed -i 's#^ExecStart=.*#ExecStart=/opt/lfcs/tick.sh#' /etc/systemd/system/lfcs-ticker.service
systemctl daemon-reload
systemctl enable --now lfcs-ticker
```

</details>
