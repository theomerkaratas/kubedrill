# A Pod with its own DNS settings

Create a Pod `app` in Namespace `sv14` (image `busybox:1.36`, command `sleep 1d`) whose only nameserver is `9.9.9.9`.

<details>
<summary>Hint 1</summary>

`dnsPolicy: None` together with `dnsConfig.nameservers`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: sv14}
spec:
  terminationGracePeriodSeconds: 0
  dnsPolicy: None
  dnsConfig:
    nameservers: [9.9.9.9]
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
kubectl -n sv14 wait --for=condition=Ready pod --all --timeout=180s
```

This Pod can no longer resolve Service names, because it never asks CoreDNS.

</details>
