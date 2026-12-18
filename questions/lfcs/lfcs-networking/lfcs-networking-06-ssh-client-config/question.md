# Create an SSH key and a client configuration

- Create an ed25519 key pair `/root/.ssh/lfcs_ed25519`, without a passphrase, with the comment `lfcs-lab`
- Add a host `lfcs-db` to `/root/.ssh/config`: address `10.10.10.50`, user `deploy`, port `2222`, using that key
- Check it with `ssh -G lfcs-db`

<details>
<summary>Hint</summary>

`ssh-keygen -t ed25519 -f <file> -N '' -C <comment>`. In the config file the keywords are `HostName`, `User`, `Port` and `IdentityFile`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p ~/.ssh && chmod 700 ~/.ssh
ssh-keygen -t ed25519 -f ~/.ssh/lfcs_ed25519 -N '' -C lfcs-lab
cat >> ~/.ssh/config <<'EOF'
Host lfcs-db
    HostName 10.10.10.50
    User deploy
    Port 2222
    IdentityFile ~/.ssh/lfcs_ed25519
EOF
chmod 600 ~/.ssh/config
ssh -G lfcs-db | grep -E '^(hostname|user|port|identityfile) '
```

</details>
