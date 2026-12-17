# Off the host network

Pod `exporter` in `security-38` uses the host's network namespace, which the security team forbids. Recreate it without that.

<details>
<summary>Hint</summary>

`kubectl replace --force`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n security-38 get pod exporter -o yaml | sed '/hostNetwork: true/d; s/dnsPolicy: .*/dnsPolicy: ClusterFirst/' | kubectl replace --force -f -
kubectl -n security-38 wait --for=condition=Ready pod/exporter --timeout=180s
```

</details>
