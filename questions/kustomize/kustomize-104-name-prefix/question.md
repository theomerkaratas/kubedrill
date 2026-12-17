# Prefix every name

Everything deployed from `/course/kustomize/104/app` must be named with the prefix `qa-`. Change the kustomization and apply it.

<details>
<summary>Hint</summary>

`namePrefix:`

</details>

<details>
<summary>Show solution</summary>

```bash
echo "namePrefix: qa-" >> /course/kustomize/104/app/kustomization.yaml
kubectl apply -k /course/kustomize/104/app
```

</details>
