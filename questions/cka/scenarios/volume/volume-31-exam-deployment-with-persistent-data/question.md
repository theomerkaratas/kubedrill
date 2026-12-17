# Deployment with persistent data

Create claim `blog-data` (`500Mi`, `ReadWriteOnce`, default StorageClass) in Namespace `vx-blog` and mount it at `/usr/share/nginx/html` into the existing Deployment `blog`. The Deployment must become ready.

<details>
<summary>Hint</summary>

A claim of a WaitForFirstConsumer class stays Pending until the Pod exists. That is fine.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: blog-data, namespace: vx-blog}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 500Mi}}
EOF
kubectl -n vx-blog patch deploy blog -p '{"spec":{"template":{"spec":{"volumes":[{"name":"data","persistentVolumeClaim":{"claimName":"blog-data"}}],"containers":[{"name":"nginx","volumeMounts":[{"name":"data","mountPath":"/usr/share/nginx/html"}]}]}}}}'
kubectl -n vx-blog rollout status deploy blog --timeout=180s
```

</details>
