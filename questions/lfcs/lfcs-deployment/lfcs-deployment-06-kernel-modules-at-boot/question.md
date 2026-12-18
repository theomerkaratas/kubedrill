# Load kernel modules at boot

Container networking needs the kernel modules `overlay` and `br_netfilter`.

- Make them load at every boot, in the file `/etc/modules-load.d/lfcs.conf`, one module name per line
- Nothing else goes in the file

<details>
<summary>Hint</summary>

`systemd-modules-load` ignores empty lines and lines that start with `#` or `;`. On a running system you would also load the modules now with `modprobe <name>`.

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'overlay\nbr_netfilter\n' > /etc/modules-load.d/lfcs.conf
cat /etc/modules-load.d/lfcs.conf
```

</details>
