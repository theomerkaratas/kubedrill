# A class for local disks

Create StorageClass `volume-38-local` with provisioner `kubernetes.io/no-provisioner` which binds a volume only once a Pod uses the claim, with reclaim policy `Retain`.

<details>
<summary>Hint</summary>

`volumeBindingMode` and `reclaimPolicy` are top-level fields.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: volume-38-local}
provisioner: kubernetes.io/no-provisioner
volumeBindingMode: WaitForFirstConsumer
reclaimPolicy: Retain
YAML
```

</details>
