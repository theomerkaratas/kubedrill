# Two ConfigMaps, two rules

There is an empty kustomization in `/course/k35` for the existing Namespace `k-flags`. Make it generate two ConfigMaps:

1. `feature-flags` with `DARK_MODE=on`. An external tool reads it by name, so it must have **no hash suffix**
2. `ui-text` with `TITLE=Welcome`. This one **must keep** its hash suffix

Apply the kustomization.

<details>
<summary>Hint 1</summary>

`generatorOptions` would affect both ConfigMaps. A single generator can have options of its own.

</details>

<details>
<summary>Hint 2</summary>

On the `feature-flags` generator only: `options: {disableNameSuffixHash: true}`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k35
cat >> kustomization.yaml <<EOF
configMapGenerator:
  - name: feature-flags
    literals:
      - DARK_MODE=on
    options:
      disableNameSuffixHash: true
  - name: ui-text
    literals:
      - TITLE=Welcome
EOF

kubectl apply -k .
kubectl -n k-flags get configmap
```

`options` on a single generator only affects that generator. A top-level `generatorOptions` would switch the hash off for both.

</details>
