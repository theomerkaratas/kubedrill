# Generate a ConfigMap

There is a Kustomize project at `/course/kustomize-85` with a `base` and an `overlay` for Namespace `kx-cfg`. Let the overlay generate a ConfigMap `web-settings` with `LOG_LEVEL=debug` and `REGION=eu`. The name must be exactly `web-settings`, without a hash suffix. Apply it.

<details>
<summary>Hint</summary>

`configMapGenerator` and `generatorOptions`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-85/overlay/kustomization.yaml <<'EOF'
configMapGenerator:
  - name: web-settings
    literals: [LOG_LEVEL=debug, REGION=eu]
generatorOptions:
  disableNameSuffixHash: true
EOF
kubectl apply -k /course/kustomize-85/overlay
```

</details>
