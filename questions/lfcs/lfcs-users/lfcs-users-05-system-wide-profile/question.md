# Set an environment variable and PATH for all users

The tool `lfcs-hello` is installed in `/opt/lfcs/bin`, which is not in anybody's `PATH`.

Create `/etc/profile.d/lfcs.sh` so that every login shell gets:

- The variable `LFCS_ENV` with the value `prod`, exported
- `/opt/lfcs/bin` at the front of `PATH`

Test it with a new login shell.

<details>
<summary>Hint</summary>

`bash -lc 'echo $LFCS_ENV; command -v lfcs-hello'` starts a login shell and runs a command.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/profile.d/lfcs.sh <<'EOF'
export LFCS_ENV=prod
export PATH=/opt/lfcs/bin:$PATH
EOF
bash -lc 'echo $LFCS_ENV; command -v lfcs-hello'
```

</details>
