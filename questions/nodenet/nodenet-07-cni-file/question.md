# Which CNI configuration is in use?

Write the **file name** of the CNI configuration on the control plane into `/course/nn07/cni.txt`.

<details>
<summary>Hint 1</summary>

`ls /etc/cni/net.d`

</details>

<details>
<summary>Show solution</summary>

```bash
ls /etc/cni/net.d | head -1 > /course/nn07/cni.txt
```

An empty directory here is a classic reason for a node that stays NotReady.

</details>
