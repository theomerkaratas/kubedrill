# Create a second overlay

A base is in `/course/kustomize/109/app/base`. Create the overlay `/course/kustomize/109/app/overlays/staging`, which deploys the base into Namespace `kustomize-109` with the suffix `-stg`, and apply it.

<details>
<summary>Hint</summary>

`nameSuffix:`, and the path to the base is relative.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/kustomize/109/app/overlays/staging
printf 'namespace: kustomize-109\nnameSuffix: -stg\nresources:\n  - ../../base\n' > /course/kustomize/109/app/overlays/staging/kustomization.yaml
kubectl apply -k /course/kustomize/109/app/overlays/staging
```

</details>
