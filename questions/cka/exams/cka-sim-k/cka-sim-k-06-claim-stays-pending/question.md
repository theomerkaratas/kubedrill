# A claim that stays Pending

PersistentVolume `k-amber-pv` exists, and PersistentVolumeClaim `amber-claim` in Namespace `k-amber` was created to claim it. The claim is stuck in `Pending`. There is no data in the volume yet.

Troubleshoot and fix it, so that `amber-claim` is `Bound` to `k-amber-pv`. Don't change the volume.

<details>
<summary>Hint</summary>

Compare size and access mode of the claim with the volume. Most of a claim is immutable.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n k-amber delete pvc amber-claim
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: amber-claim, namespace: k-amber}
spec:
  storageClassName: k-amber
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 100Mi}}
EOF
```

</details>
