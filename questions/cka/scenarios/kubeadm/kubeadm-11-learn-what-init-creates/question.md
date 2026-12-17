# What did kubeadm init actually do?

Look at how this cluster's control plane was built. You are already on the control plane.

1. List `/etc/kubernetes`, and then `/etc/kubernetes/manifests`
2. Compare with `kubectl -n kube-system get pods`: can you find a Pod for each file?
3. Write the names of the files in `manifests/`, **without `.yaml`**, one per line, into `/course/ka11/components.txt`

<details>
<summary>Hint 1</summary>

`ls /etc/kubernetes/manifests`

</details>

<details>
<summary>Hint 2</summary>

`ls /etc/kubernetes/manifests | sed 's/.yaml$//' > /course/ka11/components.txt`

</details>

<details>
<summary>Show solution</summary>

```bash
ls /etc/kubernetes /etc/kubernetes/manifests
kubectl -n kube-system get pods

ls /etc/kubernetes/manifests | sed 's/.yaml$//' > /course/ka11/components.txt
```

There are four: `etcd` stores the state, `kube-apiserver` is the front door, `kube-controller-manager` makes reality match the spec, and `kube-scheduler` picks a node for each new Pod. In `get pods` each appears with the node name appended.

</details>
