# Drill: Create a context (4/5)

In the kubeconfig `/course/drkug14/config` create a context `data` that uses the same cluster and user as context `admin`, with default Namespace `analytics`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
C=$(kubectl --kubeconfig /course/drkug14/config config view -o jsonpath='{.clusters[0].name}')
U=$(kubectl --kubeconfig /course/drkug14/config config view -o jsonpath='{.users[0].name}')
kubectl --kubeconfig /course/drkug14/config config set-context data --cluster=$C --user=$U --namespace=analytics
```

Try the next repetition without looking at the solution.

</details>
