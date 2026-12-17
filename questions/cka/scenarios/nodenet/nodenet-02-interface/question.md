# Which interface has that IP?

You are on the control plane. Write the **name of the interface** that carries the node's internal IP into `/course/nn02/iface.txt`. (If it is shown as `name@something`, only the part before the `@`.)

<details>
<summary>Hint 1</summary>

`ip -br addr`

</details>

<details>
<summary>Show solution</summary>

```bash
echo eth0 > /course/nn02/iface.txt
ip -br addr
```

On the exam it might be `ens3` or `enp1s0`. The method is the same.

</details>
