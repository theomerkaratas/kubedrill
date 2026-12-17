# Run a Pod as a ServiceAccount

Deployment `web` in Namespace `rb08` needs to talk to the API as ServiceAccount `bot`, which already exists. Change the Deployment accordingly.

<details>
<summary>Hint 1</summary>

It is a field of the Pod template.

</details>

<details>
<summary>Hint 2</summary>

`kubectl set serviceaccount --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb08 set serviceaccount deploy/web bot
kubectl -n rb08 rollout status deploy/web --timeout=180s
```

Changing it changes the Pod template, so the Pods are replaced.

</details>
