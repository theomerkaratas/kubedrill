# Two containers, one volume

In Namespace `k-grape`, create Pod `grape-pod`:

- main container `web`, image `nginx:1.27-alpine`, with volume `grape-logs` mounted at `/var/log/nginx`
- second container `helper`, image `busybox:1.36`, running `sleep 7200`, with the same volume mounted at `/usr/src`
- the volume is of type `emptyDir`

<details>
<summary>Hint</summary>

Generate the YAML with `kubectl run --dry-run=client -o yaml` and add the rest.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: grape-pod, namespace: k-grape}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
      volumeMounts: [{name: grape-logs, mountPath: /var/log/nginx}]
    - name: helper
      image: busybox:1.36
      command: [sleep, "7200"]
      volumeMounts: [{name: grape-logs, mountPath: /usr/src}]
  volumes:
    - name: grape-logs
      emptyDir: {}
EOF
kubectl -n k-grape wait --for=condition=Ready pod/grape-pod --timeout=180s
```

</details>
