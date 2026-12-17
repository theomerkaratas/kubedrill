# Where does traffic leave?

Write the **IP of the default gateway** of the control plane into `/course/nn04/gateway.txt`.

<details>
<summary>Hint 1</summary>

`ip route`

</details>

<details>
<summary>Show solution</summary>

```bash
ip route show default | awk '{print $3; exit}' > /course/nn04/gateway.txt
```

Everything that matches no more specific route goes there.

</details>
