# Drill: Which port does it listen on? (3/5)

On the control plane node, find the port on which **kube-scheduler** listens for HTTPS. Write only the number into `/course/drnot13/port.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
ss -tlnp | grep kube-scheduler
echo 10259 > /course/drnot13/port.txt
```

Try the next repetition without looking at the solution.

</details>
