# Recover a deleted resource of a release

Someone deleted the Service of Release `frontend` in Namespace `hx-drift` with kubectl. Recreate it **from the manifest Helm has stored for the release**. Save that full manifest to `/course/helm-98/manifest.yaml` as well.

<details>
<summary>Hint</summary>

`helm get manifest`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get manifest frontend -n hx-drift > /course/helm-98/manifest.yaml
kubectl apply -n hx-drift -f /course/helm-98/manifest.yaml
```

</details>
