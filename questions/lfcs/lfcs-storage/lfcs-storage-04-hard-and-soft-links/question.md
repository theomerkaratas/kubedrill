# Create a hard link and a symbolic link

In `/srv/lfcs-links` there are two files, `app-v1.conf` and `app-v2.conf`.

- Create a hard link `app-backup.conf` to `app-v1.conf`
- Create a symbolic link `current.conf` that points to `app-v2.conf`, with a *relative* target (so that the directory can be moved)

<details>
<summary>Hint</summary>

Work in the directory. `ln <target> <name>` makes a hard link, `ln -s <target> <name>` a symbolic link.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /srv/lfcs-links
ln app-v1.conf app-backup.conf
ln -s app-v2.conf current.conf
ls -li
```

</details>
