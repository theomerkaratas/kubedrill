# Drill: Read a kernel setting (4/5)

Write the current value of the kernel setting `net.ipv4.tcp_syncookies` on the control plane node into `/course/drnot19/value.txt` (only the value).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
sysctl -n net.ipv4.tcp_syncookies > /course/drnot19/value.txt
```

Try the next repetition without looking at the solution.

</details>
