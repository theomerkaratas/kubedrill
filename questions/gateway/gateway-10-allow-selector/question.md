# Let only some Namespaces attach

Create a Gateway `partners` in Namespace `gw10`, class `kubedrill`, listener `http` on port `80`, which accepts routes **only from Namespaces labelled `gateway-access=granted`**.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`from: Selector` plus `selector.matchLabels`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: partners, namespace: gw10}
spec:
  gatewayClassName: kubedrill
  listeners:
    - name: http
      protocol: HTTP
      port: 80
      allowedRoutes:
        namespaces:
          from: Selector
          selector:
            matchLabels: {gateway-access: granted}
EOF
```

Giving a team access later is one command: label their Namespace.

</details>
