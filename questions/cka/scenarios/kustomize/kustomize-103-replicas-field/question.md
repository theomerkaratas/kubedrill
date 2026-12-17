# Set the replica count

Make the kustomization in `/course/kustomize/103/app` run Deployment `web` with `3` replicas, without a patch file and without editing `deploy.yaml`. Apply it.

<details>
<summary>Hint</summary>

`replicas:` takes a list of `name` and `count`.

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'replicas:\n  - name: web\n    count: 3\n' >> /course/kustomize/103/app/kustomization.yaml
kubectl apply -k /course/kustomize/103/app
```

</details>
