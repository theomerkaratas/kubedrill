# Who does the node ask?

Write the first `nameserver` address from `/etc/resolv.conf` of the control plane to `/course/nodenet/40/ns.txt`.

<details>
<summary>Hint</summary>

`awk '/^nameserver/{print $2; exit}'`

</details>

<details>
<summary>Show solution</summary>

```bash
awk '/^nameserver/{print $2; exit}' /etc/resolv.conf > /course/nodenet/40/ns.txt
```

</details>
