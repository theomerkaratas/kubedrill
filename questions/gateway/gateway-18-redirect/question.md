# Redirect HTTP to HTTPS

Create an HTTPRoute `to-https` in Namespace `gw18`, attached to Gateway `web`, which redirects all requests to `https` with status code `301`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

A rule with only `filters`, no `backendRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: to-https, namespace: gw18}
spec:
  parentRefs: [{name: web}]
  rules:
    - filters:
        - type: RequestRedirect
          requestRedirect: {scheme: https, statusCode: 301}
EOF
```

No `backendRefs` is correct here: the Gateway answers by itself.

</details>
