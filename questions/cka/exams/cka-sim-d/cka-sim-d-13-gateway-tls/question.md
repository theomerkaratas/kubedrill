# From an Ingress with TLS to the Gateway API

Ingress `portal` in Namespace `d-portal` terminates TLS and has to be replaced by the Gateway API. A GatewayClass `lab` exists (no controller runs, the objects are checked).

1. Create Gateway `portal` of class `lab`, with an HTTPS listener named `https` on port `443` for the same host, terminating TLS with the same Secret as the Ingress
2. Create HTTPRoute `portal`, attached to that Gateway, with the same host, path and backend as the Ingress

Leave the Ingress in place.

<details>
<summary>Hint</summary>

`kubectl -n d-portal get ingress portal -o yaml`. In a listener: `tls.mode: Terminate` and `tls.certificateRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: portal, namespace: d-portal}
spec:
  gatewayClassName: lab
  listeners:
    - name: https
      port: 443
      protocol: HTTPS
      hostname: portal.d.test
      tls:
        mode: Terminate
        certificateRefs: [{kind: Secret, name: portal-tls}]
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: portal, namespace: d-portal}
spec:
  parentRefs: [{name: portal}]
  hostnames: [portal.d.test]
  rules:
    - matches: [{path: {type: PathPrefix, value: /}}]
      backendRefs: [{name: portal, port: 8080}]
EOF
```

</details>
