# Downward API

Create Pod `whoami` in Namespace `ox-self` (image `busybox:1.36`, command `sleep 1d`) with the environment variables `MY_POD` set to its own Pod name and `MY_NODE` set to the node it runs on, both filled in by Kubernetes.

<details>
<summary>Hint</summary>

`env[].valueFrom.fieldRef`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: whoami, namespace: ox-self}
spec:
  containers:
    - name: c
      image: busybox:1.36
      command: [sleep, 1d]
      env:
        - {name: MY_POD, valueFrom: {fieldRef: {fieldPath: metadata.name}}}
        - {name: MY_NODE, valueFrom: {fieldRef: {fieldPath: spec.nodeName}}}
EOF
```

</details>
