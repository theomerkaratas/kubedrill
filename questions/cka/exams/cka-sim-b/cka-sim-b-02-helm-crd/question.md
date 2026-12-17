# Helm chart with a CRD

1. Create Namespace `backup-system`
2. Install the Helm chart at `/course/sim-b/2/chart` as Release `backup-operator` into that Namespace, with `crds.enabled=true`
3. The file `/course/sim-b/2/resource.yaml` contains a `BackupPolicy`. Add `retentionDays: 30` under `spec`
4. Create the `BackupPolicy` from that file

It is enough that the chart is installed and the resource exists.

<details>
<summary>Hint</summary>

`helm install NAME PATH -n NAMESPACE --set key=value`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create ns backup-system
helm install backup-operator /course/sim-b/2/chart -n backup-system --set crds.enabled=true
kubectl wait --for=condition=Established crd/backuppolicies.lab.kubedrill.io --timeout=60s
sed -i 's|^spec:|spec:\n  retentionDays: 30|' /course/sim-b/2/resource.yaml
sleep 3
kubectl apply -f /course/sim-b/2/resource.yaml
```

</details>
