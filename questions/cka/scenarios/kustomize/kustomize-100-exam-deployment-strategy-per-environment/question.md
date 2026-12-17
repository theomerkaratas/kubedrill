# Deployment strategy per environment

There is a Kustomize project at `/course/kustomize-100` with a `base` and an `overlay` for Namespace `kx-prod`. In this environment Deployment `web` must run `2` replicas and use a rolling update with `maxUnavailable: 0` and `maxSurge: 1`. Implement both in the overlay and apply it.

<details>
<summary>Hint</summary>

Combine `replicas:` with a patch.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-100/overlay/kustomization.yaml <<'EOF'
replicas:
  - name: web
    count: 2
patches:
  - patch: |
      apiVersion: apps/v1
      kind: Deployment
      metadata:
        name: web
      spec:
        strategy:
          type: RollingUpdate
          rollingUpdate: {maxUnavailable: 0, maxSurge: 1}
EOF
kubectl apply -k /course/kustomize-100/overlay
```

</details>
