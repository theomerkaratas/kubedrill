# Where do the kubelet's settings live?

Find the path of the configuration file that the kubelet on `cka-control-plane` is started with (the `--config` flag) and write it to `/course/kubeadm/54/kubelet-config-path.txt`.

<details>
<summary>Hint</summary>

`systemctl cat kubelet` or `ps aux | grep kubelet`

</details>

<details>
<summary>Show solution</summary>

```bash
echo /var/lib/kubelet/config.yaml > /course/kubeadm/54/kubelet-config-path.txt
```

</details>
