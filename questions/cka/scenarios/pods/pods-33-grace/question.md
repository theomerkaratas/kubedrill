# Time to say goodbye

Create Pod `slowpoke` in `pods-33` (image `nginx:1.27-alpine`) which gets `75` seconds to shut down before it is killed.

<details>
<summary>Hint</summary>

A field directly under `spec`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pods-33 run slowpoke --image=nginx:1.27-alpine --overrides='{"spec":{"terminationGracePeriodSeconds":75}}'
```

</details>
