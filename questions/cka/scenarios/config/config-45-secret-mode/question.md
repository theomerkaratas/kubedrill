# Private file permissions

Create Pod `vault` in `config-45` (image `nginx:1.27-alpine`) with Secret `ssh` mounted at `/keys` and the files having mode `0400`.

<details>
<summary>Hint</summary>

`secret.defaultMode`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: vault, namespace: config-45}
spec:
  terminationGracePeriodSeconds: 1
  containers: [{name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: k, mountPath: /keys}]}]
  volumes: [{name: k, secret: {secretName: ssh, defaultMode: 0400}}]
YAML
kubectl -n config-45 wait --for=condition=Ready pod/vault --timeout=180s
```

</details>
