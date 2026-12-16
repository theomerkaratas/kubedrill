# Promote staging to production

Release `catalog` in Namespace `staging` has been tested and approved. Production must be an identical copy of it, except for its size.

1. Install a Release named `catalog` in the new Namespace `production`
2. It must use the **same chart and chart version** as the staging Release (the chart comes from the `podinfo` repository)
3. It must use the **same user-supplied values** as the staging Release, except that production runs `3` replicas
4. Do not change the staging Release

<details>
<summary>Hint 1</summary>

You need two facts from staging: which chart version it runs, and which values were set on it.

</details>

<details>
<summary>Hint 2</summary>

`helm list -n staging` for the version, `helm get values catalog -n staging -o yaml > file` for the values. Then `helm install ... -f file --set replicaCount=3`

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -n staging                                  # chart version
helm get values catalog -n staging -o yaml > /tmp/catalog-values.yaml
cat /tmp/catalog-values.yaml

helm install catalog podinfo/podinfo --version 6.7.0 \
  -n production --create-namespace \
  -f /tmp/catalog-values.yaml --set replicaCount=3

helm get values catalog -n production
```

Without `--version 6.7.0` you would get the newest chart, which is not what was tested.

</details>
