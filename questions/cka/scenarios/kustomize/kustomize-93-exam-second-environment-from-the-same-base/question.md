# Second environment from the same base

There is a Kustomize project at `/course/kustomize-93` with a `base` and an `overlay` for Namespace `kx-dev`. Create a second overlay in `/course/kustomize-93/qa` which deploys the same base into Namespace `kx-qa` with `2` replicas, and apply it.

<details>
<summary>Hint</summary>

Copy the existing overlay and change it.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir /course/kustomize-93/qa
cat > /course/kustomize-93/qa/kustomization.yaml <<'EOF'
namespace: kx-qa
resources:
  - ../base
replicas:
  - name: web
    count: 2
EOF
kubectl apply -k /course/kustomize-93/qa
```

</details>
