# Where do static Pods come from?

Write the directory from which the kubelet on the control plane loads its static Pods to `/course/nodes/36/path.txt`.

<details>
<summary>Hint</summary>

`grep staticPodPath /var/lib/kubelet/config.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
awk '/staticPodPath/{print $2}' /var/lib/kubelet/config.yaml > /course/nodes/36/path.txt
```

</details>
