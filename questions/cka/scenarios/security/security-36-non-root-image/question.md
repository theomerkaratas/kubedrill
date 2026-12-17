# Refused because of root

Pod `strict` in `security-36` is stuck with `container has runAsNonRoot and image will run as root`. Keep `runAsNonRoot: true` and make the Pod run, as user `10001`.

<details>
<summary>Hint</summary>

Add `runAsUser` and recreate the Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n security-36 get pod strict -o yaml | sed 's/runAsNonRoot: true/runAsNonRoot: true\n    runAsUser: 10001/' | kubectl replace --force -f -
kubectl -n security-36 wait --for=condition=Ready pod/strict --timeout=180s
```

</details>
