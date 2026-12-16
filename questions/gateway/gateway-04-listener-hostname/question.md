# A listener for one hostname

Create a Gateway `shop` in Namespace `gw04`, class `kubedrill`, with a listener `shop`: HTTP on port `80`, accepting **only** `shop.example.com`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`hostname` is a field of the listener.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: shop, namespace: gw04}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: shop, protocol: HTTP, port: 80, hostname: shop.example.com}
EOF
```

Requests for any other host don't match this listener at all.

</details>
