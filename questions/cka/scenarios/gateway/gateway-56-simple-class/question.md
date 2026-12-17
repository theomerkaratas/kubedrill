# A GatewayClass

Create GatewayClass `gateway-56-gc` with controllerName `kubedrill.io/gateway`. Only the object is checked.

<details>
<summary>Hint</summary>

`spec.controllerName`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: gateway-56-gc}
spec:
  controllerName: kubedrill.io/gateway
YAML
```

</details>
