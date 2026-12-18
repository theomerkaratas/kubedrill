# Find the package that owns a file, and hold it

- Find the package that owns `/usr/sbin/useradd` and write only its name to `/root/lfcs-owner.txt`
- Put that package on hold, so that `apt` does not upgrade it

<details>
<summary>Hint</summary>

`dpkg -S` prints `package: /path`. `apt-mark showhold` lists the held packages. Undo the hold when you are done with `apt-mark unhold`.

</details>

<details>
<summary>Show solution</summary>

```bash
pkg=$(dpkg -S /usr/sbin/useradd | cut -d: -f1)
echo "$pkg" > /root/lfcs-owner.txt
apt-mark hold "$pkg"
apt-mark showhold
```

</details>
