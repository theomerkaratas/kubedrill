# Common labels without touching selectors

There is a Kustomize project at `/course/kustomize-84` with a `base` and an `overlay` for Namespace `kx-cost`. The overlay is already applied. Add label `cost-center=cc42` to all its resources **without changing any selector**, and apply it again.

<details>
<summary>Hint</summary>

`labels:` has `includeSelectors`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-84/overlay/kustomization.yaml <<'EOF'
labels:
  - pairs: {cost-center: cc42}
    includeSelectors: false
EOF
kubectl apply -k /course/kustomize-84/overlay
```

</details>
