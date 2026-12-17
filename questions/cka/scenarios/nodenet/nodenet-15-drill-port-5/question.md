# Drill: Which port does it listen on? (5/5)

On the control plane node, find the port on which **etcd** listens for **client** requests. Write only the number into `/course/drnot15/port.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
ss -tlnp | grep etcd
echo 2379 > /course/drnot15/port.txt
```

Try the next repetition without looking at the solution.

</details>
