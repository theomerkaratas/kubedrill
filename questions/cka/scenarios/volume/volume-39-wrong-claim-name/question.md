# A Pod waiting for a claim

Pod `reader` in `volume-39` is Pending. A bound claim for it exists already. Fix the Pod.

<details>
<summary>Hint</summary>

Compare `kubectl get pvc` with `spec.volumes`. Recreate the Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n volume-39 get pod reader -o yaml | sed 's/claimName: dta/claimName: data/' | kubectl replace --force -f -
kubectl -n volume-39 wait --for=condition=Ready pod/reader --timeout=180s
```

</details>
