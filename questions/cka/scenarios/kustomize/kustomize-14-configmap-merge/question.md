# Override part of a generated ConfigMap

The base in `/course/k14/base` generates a ConfigMap `app-settings` with three keys, which Deployment `notify` reads as environment variables. It is running in Namespace `k-settings` from `/course/k14/overlays/prod`.

1. In production, `LOG_LEVEL` must be `warn` and `REGION` must be `eu-central`
2. `TIMEOUT` must keep coming from the base. Do not repeat it in the overlay
3. Do not modify the base
4. Apply the change, so that the Deployment uses the new values

<details>
<summary>Hint 1</summary>

You can declare a generator with the same name in the overlay, and say how it should combine with the one from the base.

</details>

<details>
<summary>Hint 2</summary>

`configMapGenerator` with `name: app-settings`, `behavior: merge` and only the two keys you want to change.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k14/overlays/prod
cat >> kustomization.yaml <<EOF
configMapGenerator:
  - name: app-settings
    behavior: merge
    literals:
      - LOG_LEVEL=warn
      - REGION=eu-central
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-settings rollout status deployment/notify
kubectl -n k-settings exec deploy/notify -- env | grep -E 'LOG_LEVEL|REGION|TIMEOUT'
```

`behavior` can be `create` (the default), `merge` or `replace`. With `replace`, `TIMEOUT` would be gone. Because the content changes, the hash in the ConfigMap name changes too, and that is what triggers the rollout.

</details>
