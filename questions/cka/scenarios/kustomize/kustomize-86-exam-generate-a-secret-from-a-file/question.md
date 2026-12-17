# Generate a Secret from a file

There is a Kustomize project at `/course/kustomize-86` with a `base` and an `overlay` for Namespace `kx-sec`. The file `/course/kustomize-86/overlay/api.key` holds a key. Let the overlay generate Secret `web-api` with that file under the key `api.key`, without a hash suffix, and apply it.

<details>
<summary>Hint</summary>

`secretGenerator` takes `files`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-86/overlay/kustomization.yaml <<'EOF'
secretGenerator:
  - name: web-api
    files: [api.key]
generatorOptions:
  disableNameSuffixHash: true
EOF
kubectl apply -k /course/kustomize-86/overlay
```

</details>
