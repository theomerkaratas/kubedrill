# Which CNI is this?

Write the file name (without the directory) of the CNI configuration that the control plane node uses to `/course/nodenet/39/cni.txt`.

<details>
<summary>Hint</summary>

`ls /etc/cni/net.d`

</details>

<details>
<summary>Show solution</summary>

```bash
ls /etc/cni/net.d | head -1 > /course/nodenet/39/cni.txt
```

</details>
