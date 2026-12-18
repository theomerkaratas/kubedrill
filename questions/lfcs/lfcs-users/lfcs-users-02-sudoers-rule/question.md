# Allow a group to restart one service with sudo

The user `lfcs_op` is a member of the group `lfcs-ops`.

Members of `lfcs-ops` must be able to run exactly `/usr/bin/systemctl restart lfcs-api` as root, without a password, and nothing else.

- Create `/etc/sudoers.d/lfcs-ops` with the rule, and mode `0440`
- Validate it with `visudo`

<details>
<summary>Hint</summary>

The rule has the form `%group host=(runas) NOPASSWD: command`. `sudo -l -U lfcs_op` shows what the user may run.

</details>

<details>
<summary>Show solution</summary>

```bash
echo '%lfcs-ops ALL=(root) NOPASSWD: /usr/bin/systemctl restart lfcs-api' > /etc/sudoers.d/lfcs-ops
chmod 0440 /etc/sudoers.d/lfcs-ops
visudo -cf /etc/sudoers.d/lfcs-ops
sudo -l -U lfcs_op
```

</details>
