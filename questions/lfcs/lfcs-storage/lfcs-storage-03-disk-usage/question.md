# Find what fills a disk

The directory `/var/tmp/lfcs-disk` is using too much space.

- Write the full path of its largest file to `/root/lfcs-biggest.txt`. Don't delete that file
- Delete the files `*.log` in the directory (and below) that are older than 30 days. Keep the newer logs

<details>
<summary>Hint</summary>

`find <dir> -type f -printf '%s %p\n' | sort -n | tail -1` prints the biggest file.

</details>

<details>
<summary>Show solution</summary>

```bash
find /var/tmp/lfcs-disk -type f -printf '%s %p\n' | sort -n | tail -1
find /var/tmp/lfcs-disk -type f -printf '%s %p\n' | sort -n | tail -1 | cut -d' ' -f2 > /root/lfcs-biggest.txt
find /var/tmp/lfcs-disk -name '*.log' -mtime +30 -delete
```

</details>
