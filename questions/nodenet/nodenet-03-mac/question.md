# What is the MAC address?

Write the **MAC address** of interface `eth0` on the control plane into `/course/nn03/mac.txt`.

<details>
<summary>Hint 1</summary>

`ip link show eth0`

</details>

<details>
<summary>Show solution</summary>

```bash
cat /sys/class/net/eth0/address > /course/nn03/mac.txt
```

`/sys/class/net/<if>/address` holds the same value, without any parsing.

</details>
