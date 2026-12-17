# Drill: Read a kernel setting (3/5)

Write the current value of the kernel setting `net.ipv4.ip_local_port_range` on the control plane node into `/course/drnot18/value.txt` (only the value).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
sysctl -n net.ipv4.ip_local_port_range > /course/drnot18/value.txt
```

Try the next repetition without looking at the solution.

</details>
