# Drill: Change the image tag with kustomize (1/5)

`/course/drkue76/app` contains a kustomization with Deployment `web` (image `nginx:1.27-alpine`). Using the `images` field, deploy it with tag `1.26-alpine`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/drkue76/app/kustomization.yaml <<'EOF'
images:
  - name: nginx
    newTag: "1.26-alpine"
EOF
kubectl apply -k /course/drkue76/app
```

Try the next repetition without looking at the solution.

</details>
