# An expandable StorageClass

Create a StorageClass `f-local-expand`:

- provisioner `rancher.io/local-path`
- volume binding mode `WaitForFirstConsumer`
- volume expansion enabled

<details>
<summary>Hint</summary>

There is no imperative command for it. Copy one from the docs.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: f-local-expand}
provisioner: rancher.io/local-path
volumeBindingMode: WaitForFirstConsumer
allowVolumeExpansion: true
EOF
```

</details>
