# Bind a claim by label

StorageClass `l-coconut` exists already.

1. Create PersistentVolume `l-coconut-pv`: `100Mi`, access mode `ReadWriteMany`, that StorageClass, type `hostPath` with path `/var/tmp/coconut`, **only available on node `cka-worker`**, and with the label `storage-tier: gold`
2. Create PersistentVolumeClaim `coconut-claim` in Namespace `l-coconut`: `50Mi`, `ReadWriteMany`, that StorageClass, selecting the volume with `matchLabels`

<details>
<summary>Hint</summary>

`spec.nodeAffinity` pins a volume to a node, `spec.selector` of a claim matches labels of volumes.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolume
metadata: {name: l-coconut-pv, labels: {storage-tier: gold}}
spec:
  capacity: {storage: 100Mi}
  accessModes: [ReadWriteMany]
  storageClassName: l-coconut
  hostPath: {path: /var/tmp/coconut}
  nodeAffinity:
    required:
      nodeSelectorTerms:
        - matchExpressions:
            - {key: kubernetes.io/hostname, operator: In, values: [cka-worker]}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: coconut-claim, namespace: l-coconut}
spec:
  storageClassName: l-coconut
  accessModes: [ReadWriteMany]
  selector: {matchLabels: {storage-tier: gold}}
  resources: {requests: {storage: 50Mi}}
EOF
```

</details>
