# Host aliases

Create Pod `tester` in Namespace `ox-hosts` (image `busybox:1.36`, command `sleep 1d`) in which the name `vault.lab.internal` resolves to `192.0.2.77` through `/etc/hosts`. Don't write to the file yourself.

<details>
<summary>Hint</summary>

`hostAliases`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: tester, namespace: ox-hosts}
spec:
  hostAliases:
    - {ip: 192.0.2.77, hostnames: [vault.lab.internal]}
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
