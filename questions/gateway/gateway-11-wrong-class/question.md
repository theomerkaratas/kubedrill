# The Gateway nobody picks up

Gateway `web` in Namespace `gw11` has never received an address. The only GatewayClass the platform offers is called `kubedrill`. Find the problem and fix it.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n gw11 get gateways.gateway.networking.k8s.io web -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: web, namespace: gw11}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: http, protocol: HTTP, port: 80}
EOF
```

The class name had a typo: `kubedril`.

</details>
