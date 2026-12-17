# Which user reaches which cluster

The kubeconfig for this task is `/course/kubeconfig-24/config`. Leave your normal kubeconfig alone.

Write the names of all **contexts that use user `bora`** to `/course/kubeconfig-24/answer`, one per line, sorted.

<details>
<summary>Hint</summary>

`kubectl config get-contexts` shows the user of each context.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-24/config view -o jsonpath='{range .contexts[?(@.context.user=="bora")]}{.name}{"\n"}{end}' | sort > /course/kubeconfig-24/answer
```

</details>
