# Generate a ConfigMap

Make `/course/kustomize/106/app` generate ConfigMap `flags` with `DARK_MODE=on`, **without** the hash suffix in its name, and apply it into `kustomize-106`.

<details>
<summary>Hint</summary>

`configMapGenerator` and `generatorOptions.disableNameSuffixHash`

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize/106/app/kustomization.yaml <<EOT
configMapGenerator:
  - name: flags
    literals: [DARK_MODE=on]
generatorOptions:
  disableNameSuffixHash: true
EOT
kubectl apply -k /course/kustomize/106/app
```

</details>
