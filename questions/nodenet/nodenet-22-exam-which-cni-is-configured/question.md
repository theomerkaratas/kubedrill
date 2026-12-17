# Which CNI is configured

Write the **file name** (without the directory) of the CNI configuration that the control plane node uses to `/course/nodenet-22/file`.

<details>
<summary>Hint</summary>

CNI configurations live in `/etc/cni/net.d`.

</details>

<details>
<summary>Show solution</summary>

```bash
ls /etc/cni/net.d | head -1 > /course/nodenet-22/file
```

</details>
