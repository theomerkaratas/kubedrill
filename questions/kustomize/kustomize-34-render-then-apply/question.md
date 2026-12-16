# Review first, deploy second

The overlay in `/course/k34/overlays/prod` has never been deployed. Your change process requires that the exact YAML is stored before anything reaches the cluster.

1. Render the overlay to `/course/k34/rendered.yaml`
2. Deploy the application **from that file**

<details>
<summary>Hint 1</summary>

Split `kubectl apply -k` into its two halves.

</details>

<details>
<summary>Hint 2</summary>

`kubectl kustomize <dir> > file`, then `kubectl apply -f file`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k34
kubectl kustomize overlays/prod > rendered.yaml
cat rendered.yaml

kubectl apply -f rendered.yaml
kubectl -n k-report-web get deploy,svc
```

Remember the two flags: `-k` takes a directory with a `kustomization.yaml`, `-f` takes plain manifests.

</details>
