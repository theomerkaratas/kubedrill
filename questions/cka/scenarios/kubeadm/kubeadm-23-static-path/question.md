# Where do static Pods live?

Find the directory that the kubelet on this node watches for static Pods, and write it into `/course/ax23/path.txt`. Read it from the configuration, do not guess.

<details>
<summary>Hint 1</summary>

`grep staticPodPath /var/lib/kubelet/config.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
awk '/^staticPodPath/{print $2}' /var/lib/kubelet/config.yaml > /course/ax23/path.txt
```

If a control plane Pod is missing in an exam task, this directory is where to look.

</details>
