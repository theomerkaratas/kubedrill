# Make a shared project directory and a drop box

- Create `/srv/lfcs-project`, owned by `root`, group `lfcs-devs`. Members of the group read and write, others have no access. New files must get the group `lfcs-devs` too
- Create `/srv/lfcs-drop`, which everybody may use, but where nobody can delete the files of somebody else

<details>
<summary>Hint</summary>

Mode `2770` is setgid with `rwxrwx---`. Mode `1777` is the sticky bit with `rwxrwxrwx`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /srv/lfcs-project /srv/lfcs-drop
chown root:lfcs-devs /srv/lfcs-project
chmod 2770 /srv/lfcs-project
chmod 1777 /srv/lfcs-drop
ls -ld /srv/lfcs-project /srv/lfcs-drop
```

</details>
