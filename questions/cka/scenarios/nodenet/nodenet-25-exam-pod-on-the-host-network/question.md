# Pod on the host network

Create Pod `sniffer` in Namespace `yx-host` (image `busybox:1.36`, command `sleep 1d`) which uses the **network of its node** instead of its own, and still resolves cluster Service names.

<details>
<summary>Hint</summary>

`hostNetwork` changes the default DNS behaviour. Look at the values of `dnsPolicy`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: sniffer, namespace: yx-host}
spec:
  hostNetwork: true
  dnsPolicy: ClusterFirstWithHostNet
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
