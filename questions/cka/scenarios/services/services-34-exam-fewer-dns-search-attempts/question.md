# Fewer DNS search attempts

Create Pod `crawler` in Namespace `dx-crawl` (image `busybox:1.36`, command `sleep 1d`) whose resolver uses `ndots:2`, while keeping the normal cluster DNS.

<details>
<summary>Hint</summary>

`dnsConfig.options`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: crawler, namespace: dx-crawl}
spec:
  dnsConfig:
    options: [{name: ndots, value: "2"}]
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
