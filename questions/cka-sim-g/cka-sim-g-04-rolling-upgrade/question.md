# Deploy, then upgrade with a rolling update

In Namespace `g-catalog`:

1. Create Deployment `catalog-web` with image `nginx:1.26-alpine` and 1 replica, and let it become ready
2. Upgrade it to `nginx:1.27-alpine` with a rolling update

Use `kubectl apply` for both steps. The first version must still be visible in the rollout history.

<details>
<summary>Hint</summary>

Write the manifest to a file, apply it, change the image in the file, apply it again. Don't delete the Deployment in between.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/tmp/catalog-web.yaml
kubectl -n g-catalog create deployment catalog-web --image=nginx:1.26-alpine --dry-run=client -o yaml > $f
kubectl -n g-catalog apply -f $f
kubectl -n g-catalog rollout status deployment catalog-web --timeout=180s
sed -i 's|nginx:1.26-alpine|nginx:1.27-alpine|' $f
kubectl -n g-catalog apply -f $f
kubectl -n g-catalog rollout status deployment catalog-web --timeout=180s
```

</details>
