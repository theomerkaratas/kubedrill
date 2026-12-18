# Mount a tmpfs now and at boot

- Create the directory `/mnt/lfcs-cache`
- Mount a `tmpfs` of `64m` on it, with mode `0750`
- Make the mount permanent with a line in `/etc/fstab`, and mount it using that line

<details>
<summary>Hint</summary>

The options are `size=64m,mode=0750`. `findmnt /mnt/lfcs-cache` and `df -h /mnt/lfcs-cache` show the result.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /mnt/lfcs-cache
echo 'tmpfs /mnt/lfcs-cache tmpfs size=64m,mode=0750 0 0' >> /etc/fstab
mount /mnt/lfcs-cache
findmnt /mnt/lfcs-cache
df -h /mnt/lfcs-cache
```

</details>
