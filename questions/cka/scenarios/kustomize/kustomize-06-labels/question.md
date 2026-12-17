# Add a cost-center label

Finance requires all workloads to carry the label `cost-center: cc-42`. Application `ledger` is **already running** in Namespace `k-ledger`, deployed from `/course/k6/overlays/prod`.

1. Using Kustomize, add the label `cost-center: cc-42` to the Deployment, the Service **and the Pods**
2. Do not change any selectors
3. Apply the change. The existing Deployment must not be deleted

<details>
<summary>Hint 1</summary>

A Deployment's selector is immutable, so the old `commonLabels` is the wrong tool. But the Pods still need the label.

</details>

<details>
<summary>Hint 2</summary>

Use `labels:` with `pairs:`, `includeSelectors: false` and `includeTemplates: true`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k6/overlays/prod
cat >> kustomization.yaml <<EOF
labels:
  - pairs:
      cost-center: cc-42
    includeSelectors: false
    includeTemplates: true
EOF

kubectl diff -k . || true
kubectl apply -k .
```

`commonLabels` would also change `spec.selector`, which is immutable on a Deployment.

</details>
