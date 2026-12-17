# Label resources without touching selectors

Add the label `env: prod` to the resources from `/course/kx55/app`, but **not** to the Deployment selector. Apply to Namespace `kx55`.

<details>
<summary>Hint 1</summary>

Use `labels`, not `commonLabels`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kx55/app/kustomization.yaml <<'EOF'
labels:
  - pairs: {env: prod}
    includeSelectors: false
EOF
kubectl apply -n kx55 -k /course/kx55/app
```

`commonLabels` would have put `env: prod` into the selector as well.

</details>
