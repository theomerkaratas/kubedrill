# Scale in the overlay

There is a Kustomize project at `/course/kustomize-81` with a `base` and an `overlay` for Namespace `kx-orders`. Change the **overlay** so Deployment `web` runs with `3` replicas, without editing the base, and apply it.

<details>
<summary>Hint</summary>

`replicas:` is a top-level field of a kustomization.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-81/overlay/kustomization.yaml <<'EOF'
replicas:
  - name: web
    count: 3
EOF
kubectl apply -k /course/kustomize-81/overlay
```

</details>
