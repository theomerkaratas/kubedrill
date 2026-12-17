# An entry in /etc/hosts

Create Pod `legacy` in `pods-34` (image `nginx:1.27-alpine`) in which the name `erp.internal` resolves to `10.77.0.9` through `/etc/hosts`.

<details>
<summary>Hint</summary>

`spec.hostAliases`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pods-34 run legacy --image=nginx:1.27-alpine --overrides='{"spec":{"hostAliases":[{"ip":"10.77.0.9","hostnames":["erp.internal"]}]}}'
kubectl -n pods-34 wait --for=condition=Ready pod/legacy --timeout=180s
```

</details>
