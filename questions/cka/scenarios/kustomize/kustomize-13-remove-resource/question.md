# Remove a resource from one environment

The base in `/course/k13/base` contains a Service `debug-console`. Developers need it, but a security scan found that it is also running in production, in Namespace `k-live`.

1. Change the overlay `/course/k13/overlays/prod` so that Service `debug-console` is no longer part of its output
2. Do not modify the base
3. Make sure the Service no longer exists in Namespace `k-live`. Everything else must keep running

<details>
<summary>Hint 1</summary>

A strategic merge patch can also delete a whole resource. And think about what `kubectl apply` does with objects which disappear from its input.

</details>

<details>
<summary>Hint 2</summary>

A patch containing `$patch: delete` plus the Service's `apiVersion`, `kind` and `metadata.name`. Then delete the live Service yourself.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k13/overlays/prod
cat >> kustomization.yaml <<'EOF'
patches:
  - patch: |-
      $patch: delete
      apiVersion: v1
      kind: Service
      metadata:
        name: debug-console
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-live delete service debug-console
kubectl -n k-live get all
```

`$patch: delete` removes a resource from the rendered output. `kubectl apply -k` does **not** delete objects which have disappeared from the output, so the live Service has to be deleted as well. Note the quotes in `<<'EOF'`: without them, the shell would replace `$patch`.

</details>
