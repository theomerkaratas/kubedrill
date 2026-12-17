# Migrate an Ingress to Gateway API

There is an Ingress `legacy` in Namespace `gw30`. Read it, and create its equivalent:

1. A Gateway `edge` with class `kubedrill`, listener `http` on port `80`
2. An HTTPRoute `legacy` attached to it, with the same hostname, path and backend

Leave the Ingress in place.

<details>
<summary>Hint 1</summary>

`kubectl -n gw30 get ingress legacy -o yaml`

</details>

<details>
<summary>Hint 2</summary>

Take host, path, service name and port from there.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: edge, namespace: gw30}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: http, protocol: HTTP, port: 80}
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: legacy, namespace: gw30}
spec:
  parentRefs: [{name: edge}]
  hostnames: [docs.example.com]
  rules:
    - matches: [{path: {type: PathPrefix, value: /guides}}]
      backendRefs: [{name: docs, port: 3000}]
EOF
```

Keeping the old Ingress until the new route is verified is what you would do in production too.

</details>
