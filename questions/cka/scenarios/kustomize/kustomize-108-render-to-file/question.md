# Save the rendered output

Render the overlay `/course/kustomize/108/app/overlays/prod` into `/course/kustomize/108/prod.yaml`. Don't apply anything.

<details>
<summary>Hint</summary>

Redirect the output of `kubectl kustomize`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl kustomize /course/kustomize/108/app/overlays/prod > /course/kustomize/108/prod.yaml
```

</details>
