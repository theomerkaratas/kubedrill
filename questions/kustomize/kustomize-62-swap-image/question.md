# Swap nginx for httpd

`/course/kz62/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz62`. Nothing is applied yet. Deploy it with image `httpd:2.4-alpine` instead of nginx. Use the `images` field, no patch and no edit of `deployment.yaml`.

<details>
<summary>Hint 1</summary>

You need `newName` and `newTag`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kz62/app/kustomization.yaml <<'EOF'
images:
  - name: nginx
    newName: httpd
    newTag: 2.4-alpine
EOF
kubectl apply -k /course/kz62/app
```

`name` matches the image name without the tag.

</details>
