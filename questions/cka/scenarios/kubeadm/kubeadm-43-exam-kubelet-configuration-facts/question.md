# Kubelet configuration facts

On the control plane, find the kubelet configuration file. Write its `staticPodPath` to `/course/kubeadm-43/static-path` and the first `clusterDNS` address to `/course/kubeadm-43/dns`.

<details>
<summary>Hint</summary>

`ps aux | grep kubelet` shows the `--config` flag.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/var/lib/kubelet/config.yaml
awk '/^staticPodPath:/{print $2}' $f > /course/kubeadm-43/static-path
awk '/^clusterDNS:/{getline; print $2}' $f > /course/kubeadm-43/dns
```

</details>
