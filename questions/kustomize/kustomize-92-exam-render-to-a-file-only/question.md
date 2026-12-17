# Render to a file only

There is a Kustomize project at `/course/kustomize-92` with a `base` and an `overlay` for Namespace `kx-review`. Write the fully rendered manifests of the overlay to `/course/kustomize-92/review.yaml`. **Nothing may be applied to the cluster.**

<details>
<summary>Hint</summary>

`kubectl kustomize`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl kustomize /course/kustomize-92/overlay > /course/kustomize-92/review.yaml
```

</details>
