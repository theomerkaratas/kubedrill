# Build a context

You work on the file `/course/kc06/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc06/config`.

User `ci-bot` already exists in it. Create a context `ci` that uses the cluster of context `admin`, user `ci-bot` and Namespace `builds`.

<details>
<summary>Hint 1</summary>

Find the cluster name with `kubectl config get-contexts`.

</details>

<details>
<summary>Show solution</summary>

```bash
C=$(kubectl --kubeconfig /course/kc06/config config view -o jsonpath='{.clusters[0].name}')
kubectl --kubeconfig /course/kc06/config config set-context ci --cluster=$C --user=ci-bot --namespace=builds
```

One file can hold as many of these combinations as you like.

</details>
