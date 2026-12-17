# A kubeconfig that cannot connect

The kubeconfig file `/course/sim-f/9/ops.kubeconfig` does not work. Find the problem and fix the file, so that this succeeds:

```
kubectl --kubeconfig /course/sim-f/9/ops.kubeconfig get nodes
```

<details>
<summary>Hint</summary>

Read the error message, then compare with `/etc/kubernetes/admin.conf`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i -E 's|:9999$|:6443|' /course/sim-f/9/ops.kubeconfig
kubectl --kubeconfig /course/sim-f/9/ops.kubeconfig get nodes
```

</details>
