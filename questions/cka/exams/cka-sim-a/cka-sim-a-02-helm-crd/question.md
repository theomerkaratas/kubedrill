# Helm chart with a CRD

1. Create Namespace `cert-system`
2. Install the Helm chart at `/course/sim-a/2/chart` as Release `cert-operator` into that Namespace, with `crds.enabled=true`
3. The file `/course/sim-a/2/resource.yaml` contains a `CertIssuer`. Add `renewBeforeDays: 15` under `spec`
4. Create the `CertIssuer` from that file

It is enough that the chart is installed and the resource exists.

<details>
<summary>Hint</summary>

`helm install NAME PATH -n NAMESPACE --set key=value`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create ns cert-system
helm install cert-operator /course/sim-a/2/chart -n cert-system --set crds.enabled=true
kubectl wait --for=condition=Established crd/certissuers.lab.kubedrill.io --timeout=60s
sed -i 's|^spec:|spec:\n  renewBeforeDays: 15|' /course/sim-a/2/resource.yaml
sleep 3
kubectl apply -f /course/sim-a/2/resource.yaml
```

</details>
