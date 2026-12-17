# How big may a packet be?

Write the MTU of interface `eth0` on the control plane to `/course/nodenet/38/mtu.txt`.

<details>
<summary>Hint</summary>

`ip link show eth0` or `/sys/class/net/eth0/mtu`

</details>

<details>
<summary>Show solution</summary>

```bash
cat /sys/class/net/eth0/mtu > /course/nodenet/38/mtu.txt
```

</details>
