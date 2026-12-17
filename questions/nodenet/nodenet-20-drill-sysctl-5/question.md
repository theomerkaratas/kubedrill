# Drill: Read a kernel setting (5/5)

Write the current value of the kernel setting `net.core.somaxconn` on the control plane node into `/course/drnot20/value.txt` (only the value).

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
sysctl -n net.core.somaxconn > /course/drnot20/value.txt
```

Try the next repetition without looking at the solution.

</details>
