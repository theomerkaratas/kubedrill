# Tell the app where it runs

Create a Pod `app` in Namespace `pd03` (image `busybox:1.36`, command `sleep 1d`) with an environment variable `NODE` containing **the name of the node it runs on**. Do not hardcode it.

<details>
<summary>Hint 1</summary>

`valueFrom.fieldRef`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd03}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
      env:
        - name: NODE
          valueFrom:
            fieldRef: {fieldPath: spec.nodeName}
EOF
kubectl -n pd03 wait --for=condition=Ready pod --all --timeout=180s
```

The value is filled in after scheduling, so it is right wherever the Pod lands.

</details>
