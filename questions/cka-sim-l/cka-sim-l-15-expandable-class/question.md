# An expandable StorageClass

Create StorageClass `l-banana` with:

- provisioner `kubernetes.io/no-provisioner`
- volume binding mode `WaitForFirstConsumer`
- volume expansion enabled

<details>
<summary>Hint</summary>

Search the docs for `allowVolumeExpansion`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: l-banana}
provisioner: kubernetes.io/no-provisioner
volumeBindingMode: WaitForFirstConsumer
allowVolumeExpansion: true
EOF
```

</details>
