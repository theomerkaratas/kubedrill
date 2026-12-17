# Deploy into another Namespace

`/course/kustomize/101/app` contains a Deployment with no Namespace. Make the kustomization deploy it into `kustomize-101` and apply it.

<details>
<summary>Hint</summary>

One line in `kustomization.yaml`, then `kubectl apply -k`.

</details>

<details>
<summary>Show solution</summary>

```bash
echo "namespace: kustomize-101" >> /course/kustomize/101/app/kustomization.yaml
kubectl apply -k /course/kustomize/101/app
```

</details>
