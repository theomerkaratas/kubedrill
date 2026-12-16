# Annotate everything

Every resource from `/course/kx53/app` must carry the annotation `owner: payments`. Configure that in the kustomization and apply it to Namespace `kx53`.

<details>
<summary>Hint 1</summary>

`commonAnnotations`

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kx53/app/kustomization.yaml <<'EOF'
commonAnnotations:
  owner: payments
EOF
kubectl apply -n kx53 -k /course/kx53/app
```

Unlike `commonLabels`, annotations never touch selectors, so this is safe on existing Deployments.

</details>
