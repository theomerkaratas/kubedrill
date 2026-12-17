# Protect a volume from deletion of its claim

Claim `orders-data` in Namespace `vx-orders` got its volume dynamically, so the volume would be deleted together with the claim. Change the **PersistentVolume** behind it so that it is kept.

<details>
<summary>Hint</summary>

Find the PV name in the claim's `spec.volumeName`.

</details>

<details>
<summary>Show solution</summary>

```bash
pv=$(kubectl -n vx-orders get pvc orders-data -o jsonpath='{.spec.volumeName}')
kubectl patch pv $pv -p '{"spec":{"persistentVolumeReclaimPolicy":"Retain"}}'
```

</details>
