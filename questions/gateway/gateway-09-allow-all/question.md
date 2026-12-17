# Let other Namespaces attach routes

Create a Gateway `shared` in Namespace `gw09`, class `kubedrill`, listener `http` on port `80`, which accepts routes from **all Namespaces**.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`allowedRoutes` is a field of the listener.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: shared, namespace: gw09}
spec:
  gatewayClassName: kubedrill
  listeners:
    - name: http
      protocol: HTTP
      port: 80
      allowedRoutes:
        namespaces: {from: All}
EOF
```

This is the typical "platform team owns the Gateway, app teams own their routes" setup.

</details>
