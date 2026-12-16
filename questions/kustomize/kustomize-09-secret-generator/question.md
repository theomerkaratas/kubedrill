# Provide database credentials

An external tool expects a Secret with the exact name `db-creds` in Namespace `k-data`. The application there is managed from `/course/k9/overlays/prod`.

1. Add a `secretGenerator` to the overlay which creates Secret `db-creds` with `username=app` and `password=s3cr3t`
2. The Secret must be created with exactly that name, **without** a hash suffix
3. Apply the overlay

<details>
<summary>Hint 1</summary>

Generated Secrets get a hash appended to their name by default. That can be switched off.

</details>

<details>
<summary>Hint 2</summary>

`secretGenerator` with `literals`, plus `generatorOptions: {disableNameSuffixHash: true}`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k9/overlays/prod
cat >> kustomization.yaml <<EOF
secretGenerator:
  - name: db-creds
    literals:
      - username=app
      - password=s3cr3t
generatorOptions:
  disableNameSuffixHash: true
EOF

kubectl apply -k .
kubectl -n k-data get secret
```

</details>
