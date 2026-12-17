# A StorageClass for databases

Create StorageClass `d-fast` with:

- provisioner `rancher.io/local-path`
- volumes are kept when their claim is deleted
- a volume is only created once a Pod that uses the claim is scheduled
- claims can be expanded later

It must not become the default class.

<details>
<summary>Hint</summary>

Look for `reclaimPolicy`, `volumeBindingMode` and `allowVolumeExpansion`. There is no `kubectl create storageclass`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: d-fast}
provisioner: rancher.io/local-path
reclaimPolicy: Retain
volumeBindingMode: WaitForFirstConsumer
allowVolumeExpansion: true
EOF
```

</details>
