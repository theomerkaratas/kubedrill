# Deploy a chart from an OCI registry

The company is moving its charts from classic repositories to an OCI registry. The chart is available at `oci://ghcr.io/stefanprodan/charts/podinfo`.

1. Download chart version `6.7.1` and unpack it into `/course/8/`, so that `/course/8/podinfo/Chart.yaml` exists
2. Install the chart **from that local directory** as Release `edge-web` in Namespace `edge`. The Namespace does not exist yet
3. The application must be exposed with a Service of type `NodePort` on node port `31198`

<details>
<summary>Hint 1</summary>

An OCI chart needs no `helm repo add`. Download it first, then look in its `values.yaml` for the names of the Service settings.

</details>

<details>
<summary>Hint 2</summary>

`helm pull oci://... --version <v> --untar --untardir <dir>`, then `--set service.type=NodePort` plus the key for the node port.

</details>

<details>
<summary>Show solution</summary>

```bash
helm pull oci://ghcr.io/stefanprodan/charts/podinfo --version 6.7.1 \
  --untar --untardir /course/8

# Find the names of the keys
grep -A10 '^service:' /course/8/podinfo/values.yaml

helm install edge-web /course/8/podinfo -n edge --create-namespace \
  --set service.type=NodePort --set service.nodePort=31198

kubectl -n edge get svc
```

OCI registries need no `helm repo add`.

</details>
