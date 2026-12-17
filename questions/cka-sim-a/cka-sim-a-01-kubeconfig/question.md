# Read a kubeconfig

A colleague left a kubeconfig file at `/course/sim-a/1/kubeconfig`. Extract the following from it:

1. Write all context names into `/course/sim-a/1/contexts`, one per line
2. Write the name of the current context into `/course/sim-a/1/current-context`
3. Write the client certificate of user `deployer-0451`, base64-decoded, into `/course/sim-a/1/deployer-0451.crt`

<details>
<summary>Hint</summary>

`kubectl config --help`, together with `--kubeconfig` and `-o jsonpath`.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-a/1/kubeconfig
kubectl --kubeconfig $f config get-contexts -o name > /course/sim-a/1/contexts
kubectl --kubeconfig $f config current-context > /course/sim-a/1/current-context
kubectl --kubeconfig $f config view --raw -o jsonpath='{.users[?(@.name=="deployer-0451")].user.client-certificate-data}' | base64 -d > /course/sim-a/1/deployer-0451.crt
```

</details>
