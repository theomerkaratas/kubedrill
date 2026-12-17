# A Gateway on 8080

Create Gateway `internal` in `gateway-57` with class `lab` and one listener named `web`: HTTP on port `8080`. Only the object is checked.

<details>
<summary>Hint</summary>

`spec.listeners`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: internal, namespace: gateway-57}
spec:
  gatewayClassName: lab
  listeners: [{name: web, protocol: HTTP, port: 8080}]
YAML
```

</details>
