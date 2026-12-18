# Make a directory available in a second place

The files in `/srv/lfcs-data/shared` must also be available in `/srv/lfcs-share`.

- Bind mount the first directory on the second one
- Make it permanent in `/etc/fstab`

<details>
<summary>Hint</summary>

`mount --bind <source> <target>` for now. `mount /srv/lfcs-share` uses the fstab line, so you test it.

</details>

<details>
<summary>Show solution</summary>

```bash
echo '/srv/lfcs-data/shared /srv/lfcs-share none bind 0 0' >> /etc/fstab
mount /srv/lfcs-share
findmnt /srv/lfcs-share
ls /srv/lfcs-share
```

</details>
