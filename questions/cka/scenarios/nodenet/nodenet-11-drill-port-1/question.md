# Drill: Which port does it listen on? (1/5)

On the control plane node, find the port on which **kube-apiserver** listens for API requests. Write only the number into `/course/drnot11/port.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
ss -tlnp | grep kube-apiserver
echo 6443 > /course/drnot11/port.txt
```

Try the next repetition without looking at the solution.

</details>
