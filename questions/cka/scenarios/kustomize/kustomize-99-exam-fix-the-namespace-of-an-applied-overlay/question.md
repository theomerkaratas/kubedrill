# Fix the Namespace of an applied overlay

There is a Kustomize project at `/course/kustomize-99`. Its overlay was applied with the wrong Namespace, `kx-wrong`. Change the overlay to target `kx-right`, apply it, and remove everything the overlay had created in `kx-wrong`.

<details>
<summary>Hint</summary>

Delete with the old config before you change it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl delete -k /course/kustomize-99/overlay
sed -i 's/kx-wrong/kx-right/' /course/kustomize-99/overlay/kustomization.yaml
kubectl apply -k /course/kustomize-99/overlay
```

</details>
