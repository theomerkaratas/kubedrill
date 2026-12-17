# Drill: Change the image tag with kustomize (4/5)

`/course/drkue79/app` contains a kustomization with Deployment `web` (image `nginx:1.27-alpine`). Using the `images` field, deploy it with tag `1.27.2-alpine`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/drkue79/app/kustomization.yaml <<'EOF'
images:
  - name: nginx
    newTag: "1.27.2-alpine"
EOF
kubectl apply -k /course/drkue79/app
```

Try the next repetition without looking at the solution.

</details>
