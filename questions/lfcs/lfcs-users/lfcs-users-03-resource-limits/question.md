# Limit the processes and open files of users

Create `/etc/security/limits.d/90-lfcs.conf` with these rules:

- The user `lfcs_ana`: a hard limit of `50` processes (`nproc`)
- The group `lfcs-devs`: a soft limit of `2048` and a hard limit of `4096` open files (`nofile`)

<details>
<summary>Hint</summary>

Type `soft` is the value in use, `hard` is the most that the user may raise it to. A group is written `@lfcs-devs`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/security/limits.d/90-lfcs.conf <<'EOF'
lfcs_ana    hard  nproc   50
@lfcs-devs  soft  nofile  2048
@lfcs-devs  hard  nofile  4096
EOF
```

</details>
