# Redirect to HTTPS

Create HTTPRoute `force-tls` in `gateway-63` on Gateway `edge` which answers every request with a `301` redirect to the same URL on scheme `https`. Only the object is checked.

<details>
<summary>Hint</summary>

`filters[].requestRedirect.scheme` and `statusCode`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: force-tls, namespace: gateway-63}
spec:
  parentRefs: [{name: edge}]
  rules:
    - filters: [{type: RequestRedirect, requestRedirect: {scheme: https, statusCode: 301}}]
YAML
```

</details>
