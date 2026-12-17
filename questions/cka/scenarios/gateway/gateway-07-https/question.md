# Terminate TLS at the Gateway

Create a Gateway `secure` in Namespace `gw07`, class `kubedrill`, with a listener `https`: HTTPS on port `443`, terminating TLS with the Secret `site-tls`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`tls.mode: Terminate` and `tls.certificateRefs`, both inside the listener.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: secure, namespace: gw07}
spec:
  gatewayClassName: kubedrill
  listeners:
    - name: https
      protocol: HTTPS
      port: 443
      tls:
        mode: Terminate
        certificateRefs: [{name: site-tls}]
EOF
```

With Ingress the certificate belongs to the Ingress. With Gateway API it belongs to the Gateway, so app teams never touch it.

</details>
