# Change the image tag

`/course/kustomize/102/app` deploys nginx `1.25-alpine` into `kustomize-102`. Change the tag to `1.27-alpine` **in the kustomization only**, and apply.

<details>
<summary>Hint</summary>

`images: [{name: nginx, newTag: ...}]`

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'images:\n  - name: nginx\n    newTag: 1.27-alpine\n' >> /course/kustomize/102/app/kustomization.yaml
kubectl apply -k /course/kustomize/102/app
```

</details>
