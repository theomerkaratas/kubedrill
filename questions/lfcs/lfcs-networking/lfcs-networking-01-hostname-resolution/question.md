# Resolve names with /etc/hosts

Add these entries to `/etc/hosts`:

| Address | Names |
|---|---|
| `10.10.10.50` | `db.lfcs.test` and `db` |
| `10.10.10.60` | `cache.lfcs.test` |

Then check that `getent hosts db` and `getent hosts cache.lfcs.test` answer.

<details>
<summary>Hint</summary>

Append to the file with `>>`. Don't replace it.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /etc/hosts <<'EOF'
10.10.10.50 db.lfcs.test db
10.10.10.60 cache.lfcs.test
EOF
getent hosts db
getent hosts cache.lfcs.test
```

</details>
