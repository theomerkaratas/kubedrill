# Pass TLS through untouched

Create a Gateway `db` in Namespace `gw08`, class `kubedrill`, with a listener `tls`: protocol `TLS`, port `8443`, mode `Passthrough`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

No `certificateRefs` this time. Think about why.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: db, namespace: gw08}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: tls, protocol: TLS, port: 8443, tls: {mode: Passthrough}}
EOF
```

There is no certificate reference, because the Gateway never needs one.

</details>
