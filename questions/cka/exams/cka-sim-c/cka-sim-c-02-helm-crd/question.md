# Helm chart with a CRD

1. Create Namespace `probe-system`
2. Install the Helm chart at `/course/sim-c/2/chart` as Release `probe-operator` into that Namespace, with `crds.enabled=true`
3. The file `/course/sim-c/2/resource.yaml` contains a `UptimeCheck`. Add `intervalSeconds: 45` under `spec`
4. Create the `UptimeCheck` from that file

It is enough that the chart is installed and the resource exists.

<details>
<summary>Hint</summary>

`helm install NAME PATH -n NAMESPACE --set key=value`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create ns probe-system
helm install probe-operator /course/sim-c/2/chart -n probe-system --set crds.enabled=true
kubectl wait --for=condition=Established crd/uptimechecks.lab.kubedrill.io --timeout=60s
sed -i 's|^spec:|spec:\n  intervalSeconds: 45|' /course/sim-c/2/resource.yaml
sleep 3
kubectl apply -f /course/sim-c/2/resource.yaml
```

</details>
