# Claim that stays Pending

PersistentVolumeClaim `vx-wiki` in Namespace `default` should bind to the existing PV `vx-wiki-pv`, but it stays `Pending`. Fix the **claim** (you may recreate it). Don't change the PV.

<details>
<summary>Hint</summary>

Compare size, access modes and storageClassName of both.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n default delete pvc vx-wiki
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: vx-wiki, namespace: default}
spec:
  storageClassName: vx-wiki-class
  volumeName: vx-wiki-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 300Mi}}
EOF
```

</details>
