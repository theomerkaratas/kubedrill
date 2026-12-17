# Create a GatewayClass

Create a GatewayClass `kubedrill` whose `controllerName` is `example.com/gateway-controller`.

<details>
<summary>Hint 1</summary>

It is cluster-scoped. apiVersion `gateway.networking.k8s.io/v1`.

</details>

<details>
<summary>Hint 2</summary>

The only field you need is `spec.controllerName`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: kubedrill}
spec:
  controllerName: example.com/gateway-controller
EOF
```

A GatewayClass is to a Gateway what an IngressClass is to an Ingress.

</details>
