# A kubeconfig that stopped working

A colleague cannot reach the cluster with `/course/sim-e/5/kubeconfig`. It is a copy of the admin kubeconfig that somebody edited.

Fix that file so that this works:

```
kubectl --kubeconfig /course/sim-e/5/kubeconfig get nodes
```

Don't touch `/etc/kubernetes/admin.conf`.

<details>
<summary>Hint</summary>

Compare it with `/etc/kubernetes/admin.conf`: the server line and the current context.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-e/5/kubeconfig
sed -i -E "s|server: .*|$(grep -E 'server: ' /etc/kubernetes/admin.conf | sed -E 's/^ +//')|; s|^current-context: .*|$(grep '^current-context:' /etc/kubernetes/admin.conf)|" $f
kubectl --kubeconfig $f get nodes
```

</details>
