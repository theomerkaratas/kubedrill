# Delete the claim, keep the data

Pod `exporter` in Namespace `vol-archive` has written data to the claim `invoices`. The Pod and the claim are no longer needed, but **the data must be kept**.

1. Make sure the PersistentVolume behind `invoices` is not deleted together with the claim
2. Delete Pod `exporter` and PVC `invoices`
3. The PersistentVolume must still exist afterwards, in phase `Released`

<details>
<summary>Hint 1</summary>

Check the reclaim policy of the volume before you delete anything: `kubectl get pv`

</details>

<details>
<summary>Hint 2</summary>

`persistentVolumeReclaimPolicy` can be changed on an existing PV with `kubectl patch` or `kubectl edit`.

</details>

<details>
<summary>Show solution</summary>

```bash
PV=$(kubectl -n vol-archive get pvc invoices -o jsonpath='{.spec.volumeName}')
kubectl patch pv $PV -p '{"spec":{"persistentVolumeReclaimPolicy":"Retain"}}'
kubectl -n vol-archive delete pod exporter
kubectl -n vol-archive delete pvc invoices
kubectl wait --for=jsonpath='{.status.phase}'=Released pv/$PV --timeout=60s
```

Dynamically provisioned volumes inherit the policy of their StorageClass, which is usually `Delete`. Changing it after the claim is deleted is too late.

</details>
