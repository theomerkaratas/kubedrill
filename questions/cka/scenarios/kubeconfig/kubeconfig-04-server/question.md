# Where does this file point?

You work on the file `/course/kc04/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc04/config`.

Write the **API server URL** from it into `/course/kc04/server.txt`.

<details>
<summary>Hint 1</summary>

`kubectl config view -o jsonpath='{.clusters[0].cluster.server}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc04/config config view -o jsonpath='{.clusters[0].cluster.server}' > /course/kc04/server.txt
```

When kubectl says connection refused, check this value before anything else.

</details>
