# All keys as environment variables

Secret `gateway` exists in Namespace `cx-pay`. Create Pod `charger` (image `busybox:1.36`, command `sleep 1d`) which gets **all keys** of the Secret as environment variables, each prefixed with `PAY_`.

<details>
<summary>Hint</summary>

`envFrom` supports `prefix`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: charger, namespace: cx-pay}
spec:
  containers:
    - name: c
      image: busybox:1.36
      command: [sleep, 1d]
      envFrom:
        - prefix: PAY_
          secretRef: {name: gateway}
EOF
```

</details>
