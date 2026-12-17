# Move to another registry

Application `mirror-web` is running in Namespace `k-mirror`, deployed from `/course/k12/overlays/prod`. Production may no longer pull from Docker Hub.

1. Using the overlay, change the image to `public.ecr.aws/nginx/nginx:1.27-alpine`
2. Use the Kustomize `images` field. Do not write a patch and do not modify the base
3. Apply the change

<details>
<summary>Hint 1</summary>

The `images` field can change more than the tag.

</details>

<details>
<summary>Hint 2</summary>

`images:` with `name: nginx`, `newName: <registry/path>` and `newTag: <tag>`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k12/overlays/prod
cat >> kustomization.yaml <<EOF
images:
  - name: nginx
    newName: public.ecr.aws/nginx/nginx
    newTag: 1.27-alpine
EOF

kubectl kustomize . | grep image:
kubectl apply -k .
kubectl -n k-mirror rollout status deployment/mirror-web
```

`name` is the image as it is written in the base, without the tag. `newName` replaces the repository and `newTag` replaces the tag.

</details>
