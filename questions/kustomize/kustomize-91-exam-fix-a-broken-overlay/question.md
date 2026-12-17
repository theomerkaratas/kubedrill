# Fix a broken overlay

There is a Kustomize project at `/course/kustomize-91` with a `base` and an `overlay` for Namespace `kx-fix`. The overlay does not build. Find the error, fix it and apply the overlay.

<details>
<summary>Hint</summary>

Run `kubectl kustomize` and read the error.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl kustomize /course/kustomize-91/overlay || true
sed -i 's|../bass|../base|' /course/kustomize-91/overlay/kustomization.yaml
kubectl apply -k /course/kustomize-91/overlay
```

</details>
