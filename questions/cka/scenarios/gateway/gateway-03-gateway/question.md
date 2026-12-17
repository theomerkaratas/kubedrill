# Create a Gateway

Create a Gateway `web` in Namespace `gw03`, class `kubedrill`, with one listener named `http`: protocol `HTTP`, port `80`.

<details>
<summary>Hint 1</summary>

apiVersion `gateway.networking.k8s.io/v1`, kind `Gateway`.

</details>

<details>
<summary>Hint 2</summary>

Fields: `spec.gatewayClassName` and `spec.listeners`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: web, namespace: gw03}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: http, protocol: HTTP, port: 80}
EOF
```

With a real controller, creating this would typically provision a load balancer.

</details>
