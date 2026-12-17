# Annotate all resources

There is a Kustomize project at `/course/kustomize-94` with a `base` and an `overlay` for Namespace `kx-owner`. Every resource of this environment needs the annotation `owner=team-atlas`. Implement it in the overlay and apply.

<details>
<summary>Hint</summary>

`commonAnnotations`

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-94/overlay/kustomization.yaml <<'EOF'
commonAnnotations:
  owner: team-atlas
EOF
kubectl apply -k /course/kustomize-94/overlay
```

</details>
