# One phase of init

Use a kubeadm init **phase** to write only the `kube-scheduler` static Pod manifest into a dry location: copy the result to `/course/kubeadm/55/scheduler.yaml`. The running control plane must not be changed, so use `--dry-run`.

<details>
<summary>Hint</summary>

`kubeadm init phase control-plane scheduler --dry-run` prints where it wrote the file.

</details>

<details>
<summary>Show solution</summary>

```bash
out=$(kubeadm init phase control-plane scheduler --dry-run 2>&1)
dir=$(echo "$out" | grep -oE '/etc/kubernetes/tmp/[^" ]+' | head -1)
dir=${dir%/kube-scheduler.yaml}
if [ -f "$dir/kube-scheduler.yaml" ]; then cp "$dir/kube-scheduler.yaml" /course/kubeadm/55/scheduler.yaml; else echo "$out" | sed -n '/apiVersion: v1/,$p' > /course/kubeadm/55/scheduler.yaml; fi
```

</details>
