# A Pod stuck in Pending

Pod `cache-warmer` in Namespace `j-warm` is stuck in `Pending`.

Fix it, so the Pod requests `120Mi` of memory and runs. Delete and recreate the Pod if needed.

<details>
<summary>Hint</summary>

Requests of a Pod are not freely editable: `kubectl get pod -o yaml > p.yaml`, edit, `kubectl replace --force -f p.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n j-warm get pod cache-warmer -o yaml | sed 's/120Gi/120Mi/g' | kubectl replace --force -f -
kubectl -n j-warm wait --for=condition=Ready pod/cache-warmer --timeout=180s
```

</details>
