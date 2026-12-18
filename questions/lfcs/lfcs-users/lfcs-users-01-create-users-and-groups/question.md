# Create a group and two accounts

- Create the group `lfcs-devs` with GID `3000`
- Create the user `lfcs_ana`: UID `3001`, primary group `lfcs-devs`, shell `/bin/bash`, a home directory, and the comment (GECOS field) `Ana Dev`. Her password must expire after at most `90` days
- Create the user `lfcs_ben`: UID `3002`, primary group `lfcs-devs`, shell `/usr/sbin/nologin`

<details>
<summary>Hint</summary>

`useradd -u -g -s -c -m`. For the password age: `chage -M 90 <user>`.

</details>

<details>
<summary>Show solution</summary>

```bash
groupadd -g 3000 lfcs-devs
useradd -u 3001 -g lfcs-devs -s /bin/bash -c 'Ana Dev' -m lfcs_ana
useradd -u 3002 -g lfcs-devs -s /usr/sbin/nologin lfcs_ben
chage -M 90 lfcs_ana
getent passwd lfcs_ana lfcs_ben
chage -l lfcs_ana
```

</details>
