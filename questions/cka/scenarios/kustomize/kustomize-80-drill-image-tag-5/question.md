# Drill: Change the image tag with kustomize (5/5)

`/course/drkue80/app` contains a kustomization with Deployment `web` (image `nginx:1.27-alpine`). Using the `images` field, deploy it with tag `1.26.1-alpine`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/drkue80/app/kustomization.yaml <<'EOF'
images:
  - name: nginx
    newTag: "1.26.1-alpine"
EOF
kubectl apply -k /course/drkue80/app
```

Try the next repetition without looking at the solution.

</details>
