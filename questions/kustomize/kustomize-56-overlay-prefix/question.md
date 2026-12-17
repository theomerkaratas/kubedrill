# Your first prefix overlay

`/course/kz56/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz56`. Nothing is applied yet. Without editing anything in `/course/kz56/app`, create an overlay in `/course/kz56/test` that deploys the same app with the name prefix `test-`, and apply it.

<details>
<summary>Hint 1</summary>

The overlay needs only a `kustomization.yaml` with two lines.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir /course/kz56/test
cat > /course/kz56/test/kustomization.yaml <<'EOF'
resources: [../app]
namePrefix: test-
EOF
kubectl apply -k /course/kz56/test
```

The base has no idea this overlay exists. You can add ten more.

</details>
