# Provision storage by hand

1. Create a PersistentVolume named `web-pv` with capacity `1Gi`, access mode `ReadWriteOnce`, storageClassName `manual` and hostPath `/opt/web-data`
2. Create a PersistentVolumeClaim named `web-pvc` in Namespace `vol-store` requesting `500Mi` which binds to `web-pv`

<details>
<summary>Hint 1</summary>

A PV is cluster-scoped, a PVC is namespaced. There is no `kubectl create pv`: copy the YAML from the Kubernetes docs.

</details>

<details>
<summary>Hint 2</summary>

A claim binds to a PV with the same `storageClassName`, a compatible access mode and at least the requested capacity.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolume
metadata:
  name: web-pv
spec:
  capacity:
    storage: 1Gi
  accessModes: [ReadWriteOnce]
  storageClassName: manual
  hostPath:
    path: /opt/web-data
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: web-pvc
  namespace: vol-store
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: manual
  resources:
    requests:
      storage: 500Mi
EOF
kubectl -n vol-store get pvc
```

The claim asks for 500Mi but gets the whole 1Gi volume. PVs and PVCs bind one to one.

</details>
