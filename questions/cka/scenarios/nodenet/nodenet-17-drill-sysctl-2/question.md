# Drill: Read a kernel setting (2/5)

Write the current value of the kernel setting `net.ipv4.conf.all.rp_filter` on the control plane node into `/course/drnot17/value.txt` (only the value).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
sysctl -n net.ipv4.conf.all.rp_filter > /course/drnot17/value.txt
```

Try the next repetition without looking at the solution.

</details>
