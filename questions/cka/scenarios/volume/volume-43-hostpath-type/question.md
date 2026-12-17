# A directory from the node

Create Pod `peek` in `volume-43` (image `nginx:1.27-alpine`) which mounts the node's directory `/etc/kubernetes` read-only at `/host-k8s`. The volume must require that the path **is an existing directory**.

<details>
<summary>Hint</summary>

`type: Directory`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: peek, namespace: volume-43}
spec:
  terminationGracePeriodSeconds: 1
  containers: [{name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: h, mountPath: /host-k8s, readOnly: true}]}]
  volumes: [{name: h, hostPath: {path: /etc/kubernetes, type: Directory}}]
YAML
```

</details>
