# Join a worker node

A new machine `node01` has containerd, kubeadm and kubelet installed, but it is not part of the cluster yet. Reach it with `ssh node01`.

1. Join `node01` to the cluster as a worker, using kubeadm
2. Once it is `Ready`, give it the label `pool=batch`

<details>
<summary>Hint</summary>

The control plane can print the complete join command for you.

</details>

<details>
<summary>Show solution</summary>

```bash
cmd=$(kubeadm token create --print-join-command)
ssh node01 "$cmd"
for i in $(seq 40); do kubectl get node node01 2>/dev/null | grep -q ' Ready ' && break; sleep 3; done
kubectl label node node01 pool=batch
```

</details>
