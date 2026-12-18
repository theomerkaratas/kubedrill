# Read the journal and fix a service without changing it

The service `lfcs-api` does not start. You are not allowed to change its unit file or the program `/opt/lfcs/api.sh`.

- Find the reason in `systemctl status` and the journal
- Fix it so that the program gets `PORT=8443`, and start the service

<details>
<summary>Hint</summary>

Look at the `EnvironmentFile=` line of `systemctl cat lfcs-api`.

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl cat lfcs-api
journalctl -u lfcs-api --no-pager | tail
mkdir -p /etc/lfcs
echo 'PORT=8443' > /etc/lfcs/api.env
systemctl start lfcs-api
systemctl status lfcs-api --no-pager
```

</details>
