# kubectl cannot connect

There is a small second cluster on the machine `kube-new`. Log in with `ssh kube-new` and run `kubectl get nodes`: it fails.

Identify the problem and fix it, so that `kubectl get nodes` works for `root` on that machine with the default kubeconfig. (A `NotReady` node is fine, there is no CNI plugin.)

<details>
<summary>Hint</summary>

Read the error message closely: which address is kubectl talking to? Which port does the API server listen on?

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new "sed -i -E 's|(server: https://.*):6433|\1:6443|' /root/.kube/config && kubectl get nodes"
```

</details>
