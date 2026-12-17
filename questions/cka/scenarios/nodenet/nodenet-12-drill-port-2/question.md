# Drill: Which port does it listen on? (2/5)

On the control plane node, find the port on which **the kubelet** listens for its HTTPS API (not the health port). Write only the number into `/course/drnot12/port.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
ss -tlnp | grep kubelet
echo 10250 > /course/drnot12/port.txt
```

Try the next repetition without looking at the solution.

</details>
