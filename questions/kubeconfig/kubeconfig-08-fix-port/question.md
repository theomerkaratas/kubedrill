# Connection refused

You work on the file `/course/kc08/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc08/config`.

`kubectl --kubeconfig /course/kc08/config get nodes` fails. The API server itself is fine and listens on port `6443`. Fix the file.

<details>
<summary>Hint 1</summary>

Look at `server:`, then use `kubectl config set-cluster`.

</details>

<details>
<summary>Show solution</summary>

```bash
C=$(kubectl --kubeconfig /course/kc08/config config view -o jsonpath='{.clusters[0].name}')
S=$(kubectl --kubeconfig /course/kc08/config config view -o jsonpath='{.clusters[0].cluster.server}')
kubectl --kubeconfig /course/kc08/config config set-cluster $C --server=${S%:*}:6443
```

The port said 6433. Two swapped digits are very hard to see when you are in a hurry.

</details>
