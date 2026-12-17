# The images field matches the image, not the container

A colleague wanted to upgrade the app in `/course/k48` to tag `1.27-alpine`. They added an `images` entry, applied it, got no error, and the app is **still on 1.25**.

1. Run `kubectl kustomize /course/k48` and look at the image
2. Find the mistake in `kustomization.yaml` and fix it
3. Apply, and confirm the running Deployment uses `nginx:1.27-alpine`

<details>
<summary>Hint 1</summary>

Compare `images[].name` with the container in `deployment.yaml`. What is the container called, and what is the image called?

</details>

<details>
<summary>Hint 2</summary>

It should say `name: nginx`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k48
kubectl kustomize . | grep image:
sed -i 's/name: web/name: nginx/' kustomization.yaml
kubectl kustomize . | grep image:
kubectl apply -k .
```

The entry said `name: web`, which is the container's name. No image is called `web`, so nothing matched. When an override seems to do nothing, build first and read the output.

</details>
