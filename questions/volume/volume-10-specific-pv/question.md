# Bring MySQL back

The Deployment `mysql` in Namespace `vol-db` was deleted by accident. Its data is safe on one of the PersistentVolumes of StorageClass name `db`, but there are three of them and they look alike. The right one is labelled `app=mysql`.

1. Create a PVC named `mysql` in Namespace `vol-db`, `1Gi`, `ReadWriteOnce`, which binds to **that** PersistentVolume and no other
2. Complete the manifest `/course/vol10/deployment.yaml` so that it uses the claim
3. Create the Deployment and make sure it is running

<details>
<summary>Hint 1</summary>

Without further instructions the claim may bind to any of the three volumes. `kubectl get pv --show-labels`

</details>

<details>
<summary>Hint 2</summary>

A PVC can pick its volume with `spec.selector.matchLabels`, or name it directly with `spec.volumeName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: mysql
  namespace: vol-db
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: db
  selector:
    matchLabels:
      app: mysql
  resources:
    requests:
      storage: 1Gi
EOF
sed -i 's/claimName: ""/claimName: mysql/' /course/vol10/deployment.yaml
kubectl apply -f /course/vol10/deployment.yaml
kubectl -n vol-db rollout status deployment/mysql --timeout=110s
```

Check the `VOLUME` column of `kubectl -n vol-db get pvc` before starting the app. A claim which bound to the wrong volume has to be deleted, and that volume is then `Released`.

</details>
