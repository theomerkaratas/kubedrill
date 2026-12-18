# Lock an account and force a password change

The contractor account `lfcs_tmp` must be closed.

- Lock the password of `lfcs_tmp`
- Let the account expire on `2027-06-30`
- Force a password change at the next login

<details>
<summary>Hint</summary>

`chage -E <date>` sets the expiry date and `chage -l <user>` shows the result.

</details>

<details>
<summary>Show solution</summary>

```bash
usermod -L lfcs_tmp
chage -E 2027-06-30 lfcs_tmp
chage -d 0 lfcs_tmp
chage -l lfcs_tmp
passwd -S lfcs_tmp
```

</details>
