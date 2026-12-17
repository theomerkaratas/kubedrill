# A fresh join command

Write a complete, working `kubeadm join` command for a new worker node into `/course/kubeadm/46/join.sh` on the control plane.

<details>
<summary>Hint</summary>

`kubeadm token create --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token create --print-join-command > /course/kubeadm/46/join.sh
```

</details>
