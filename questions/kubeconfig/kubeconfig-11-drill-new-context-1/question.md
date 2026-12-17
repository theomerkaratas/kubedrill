# Drill: Create a context (1/5)

In the kubeconfig `/course/drkug11/config` create a context `dev` that uses the same cluster and user as context `admin`, with default Namespace `development`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
C=$(kubectl --kubeconfig /course/drkug11/config config view -o jsonpath='{.clusters[0].name}')
U=$(kubectl --kubeconfig /course/drkug11/config config view -o jsonpath='{.users[0].name}')
kubectl --kubeconfig /course/drkug11/config config set-context dev --cluster=$C --user=$U --namespace=development
```

Try the next repetition without looking at the solution.

</details>
