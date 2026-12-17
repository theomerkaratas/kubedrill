# Generate a Secret

Make the kustomization in `/course/kx54/app` also create a Secret named **exactly** `db` with `user=admin`, and apply it to Namespace `kx54`.

<details>
<summary>Hint 1</summary>

You need `options.disableNameSuffixHash: true`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kx54/app/kustomization.yaml <<'EOF'
secretGenerator:
  - name: db
    literals: [user=admin]
    options:
      disableNameSuffixHash: true
EOF
kubectl apply -n kx54 -k /course/kx54/app
```

With the hash on, a changed Secret gets a new name, which rolls the Pods that use it. Here the name had to be fixed.

</details>
