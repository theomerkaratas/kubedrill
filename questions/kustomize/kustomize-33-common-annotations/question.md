# Who do we call at night?

Application `search-ui` is running in Namespace `k-search-ui` from `/course/k33/overlays/prod`.

1. Using Kustomize, add these annotations to **all** of its resources: `contact: sre-team` and `tier: gold`
2. Apply the change

<details>
<summary>Hint 1</summary>

There is a field which puts the same annotations on every resource of a kustomization.

</details>

<details>
<summary>Hint 2</summary>

`commonAnnotations:`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k33/overlays/prod
cat >> kustomization.yaml <<EOF
commonAnnotations:
  contact: sre-team
  tier: gold
EOF

kubectl diff -k . || true
kubectl apply -k .
kubectl -n k-search-ui describe svc search-ui
```

Annotations are not used in selectors, so `commonAnnotations` is safe to add to a running application. `commonLabels` would change the selectors.

</details>
