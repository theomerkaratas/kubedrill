# Mount a Secret as files

In Namespace `j-signer`:

1. Create Secret `signer-keys` with the key `token` and the value `kd-7741`
2. Create Pod `signer` with image `busybox:1.36` that keeps running and has the Secret mounted **read-only** at `/etc/signer`, so that `/etc/signer/token` contains the value

<details>
<summary>Hint</summary>

Search the docs for "using Secrets as files from a Pod".

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n j-signer create secret generic signer-keys --from-literal=token=kd-7741
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: signer, namespace: j-signer}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: signer
      image: busybox:1.36
      command: [sleep, infinity]
      volumeMounts: [{name: keys, mountPath: /etc/signer, readOnly: true}]
  volumes:
    - name: keys
      secret: {secretName: signer-keys}
EOF
kubectl -n j-signer wait --for=condition=Ready pod/signer --timeout=180s
```

</details>
