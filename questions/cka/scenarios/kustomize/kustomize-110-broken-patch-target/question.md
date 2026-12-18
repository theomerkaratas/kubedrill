# The kustomization does not build

`kubectl kustomize /course/kustomize/110/app` fails. The patch is meant to set `2` replicas on the Deployment of this app. Fix it and apply.

<details>
<summary>Hint</summary>

Compare `metadata.name` in the patch with the one in the Deployment.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's/name: wbe/name: web/' /course/kustomize/110/app/patch.yaml
kubectl apply -k /course/kustomize/110/app
```

</details>
