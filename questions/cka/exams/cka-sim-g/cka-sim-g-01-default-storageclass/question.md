# A new default StorageClass

Create a StorageClass `kubedrill-local` and make it a default StorageClass:

- provisioner `kubernetes.io/no-provisioner`
- volume binding mode `WaitForFirstConsumer`
- volume expansion enabled

<details>
<summary>Hint</summary>

Being the default is an annotation: `storageclass.kubernetes.io/is-default-class`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: kubedrill-local
  annotations:
    storageclass.kubernetes.io/is-default-class: "true"
provisioner: kubernetes.io/no-provisioner
volumeBindingMode: WaitForFirstConsumer
allowVolumeExpansion: true
EOF
```

</details>
