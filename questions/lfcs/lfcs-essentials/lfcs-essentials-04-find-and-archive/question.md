# Archive recently changed files

In `/srv/lfcs-conf` there are configuration files.

Create `/root/lfcs-conf.tar.gz` with the `*.conf` files that changed in the last 7 days, but not the ones in the subdirectory `old/`. The paths in the archive must be relative to `/srv/lfcs-conf` (like `web/site.conf`).

<details>
<summary>Hint</summary>

`find . -path ./old -prune -o -name '*.conf' -mtime -7 -type f -print` lists them. Hand the list to `tar -czf <archive> -T -`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /srv/lfcs-conf
find . -path ./old -prune -o -name '*.conf' -mtime -7 -type f -print | tar -czf /root/lfcs-conf.tar.gz -T -
tar -tzf /root/lfcs-conf.tar.gz
```

</details>
