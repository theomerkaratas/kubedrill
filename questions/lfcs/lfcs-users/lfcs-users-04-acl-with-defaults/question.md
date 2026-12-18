# Give a user and a group access with ACLs

The directory `/srv/lfcs-acl/reports` belongs to `root`, mode `0750`.

- Give the user `lfcs_ben` full access (`rwx`) and the group `lfcs-audit` read and execute access (`r-x`)
- Add default ACLs with the same rights, so that new files and directories get them

<details>
<summary>Hint</summary>

`setfacl -m u:lfcs_ben:rwx,g:lfcs-audit:rx <dir>`. Default entries start with `d:`, or use the option `-d`.

</details>

<details>
<summary>Show solution</summary>

```bash
setfacl -m u:lfcs_ben:rwx,g:lfcs-audit:rx /srv/lfcs-acl/reports
setfacl -d -m u:lfcs_ben:rwx,g:lfcs-audit:rx /srv/lfcs-acl/reports
getfacl /srv/lfcs-acl/reports
```

</details>
