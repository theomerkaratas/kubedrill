# Prefix every resource

There is a Kustomize project at `/course/kustomize-83` with a `base` and an `overlay` for Namespace `kx-team`. All resources of this environment must be called `staging-<name>`. Apply the overlay.

<details>
<summary>Hint</summary>

`namePrefix`

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-83/overlay/kustomization.yaml <<'EOF'
namePrefix: staging-
EOF
kubectl apply -k /course/kustomize-83/overlay
```

</details>
