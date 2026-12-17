# Two listeners on one Gateway

Create a Gateway `web` in Namespace `gw06`, class `kubedrill`, with two HTTP listeners: `public` on port `80` and `internal` on port `8080`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

Two items in the same `listeners` list.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: web, namespace: gw06}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: public, protocol: HTTP, port: 80}
    - {name: internal, protocol: HTTP, port: 8080}
EOF
```

One Gateway, one address, two ports.

</details>
