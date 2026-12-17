# One patch for every backend

`/course/kz64/app` contains three Deployments for Namespace `kz64`: `orders` and `billing` have the label `tier: backend`, `site` has `tier: frontend`. Using **one patch with a label selector**, give the two backends 2 replicas. `site` stays at 1. Apply.

<details>
<summary>Hint 1</summary>

A JSON patch file replacing `/spec/replicas`, plus `target.labelSelector`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kz64/app/two.yaml <<'EOF'
- {op: replace, path: /spec/replicas, value: 2}
EOF
cat >> /course/kz64/app/kustomization.yaml <<'EOF'
patches:
  - path: two.yaml
    target:
      kind: Deployment
      labelSelector: tier=backend
EOF
kubectl apply -k /course/kz64/app
```

A fourth backend added next year gets the patch automatically.

</details>
