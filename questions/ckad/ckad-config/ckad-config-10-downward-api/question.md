# Expose Pod information to the container

Create a Pod `whoami` in Namespace `ckad-downward-api` (`busybox:1.36`, command `sleep 3600`, memory limit `128Mi`) with these environment variables:

- `POD_NAME`: the name of the Pod
- `POD_NAMESPACE`: the Namespace of the Pod
- `NODE_NAME`: the name of the node it runs on
- `MEM_LIMIT_MI`: the memory limit of the container **in mebibytes** (so `128`)

<details>
<summary>Hint 1</summary>

`fieldPath` values: `metadata.name`, `metadata.namespace`, `spec.nodeName`. For the limit use `resourceFieldRef` with `divisor: 1Mi`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: whoami
  namespace: ckad-downward-api
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: ["sleep", "3600"]
      resources:
        limits:
          memory: 128Mi
      env:
        - name: POD_NAME
          valueFrom:
            fieldRef:
              fieldPath: metadata.name
        - name: POD_NAMESPACE
          valueFrom:
            fieldRef:
              fieldPath: metadata.namespace
        - name: NODE_NAME
          valueFrom:
            fieldRef:
              fieldPath: spec.nodeName
        - name: MEM_LIMIT_MI
          valueFrom:
            resourceFieldRef:
              containerName: app
              resource: limits.memory
              divisor: 1Mi
YAML
```

</details>
