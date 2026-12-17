# Rewrite the path

Create an HTTPRoute `shop` in Namespace `gw19`, attached to Gateway `web`: requests with prefix `/shop` go to Service `shop` port `80`, **with `/shop` replaced by `/`**.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

One rule with `matches`, `filters` and `backendRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shop, namespace: gw19}
spec:
  parentRefs: [{name: web}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /shop}}]
      filters:
        - type: URLRewrite
          urlRewrite:
            path: {type: ReplacePrefixMatch, replacePrefixMatch: /}
      backendRefs: [{name: shop, port: 80}]
EOF
```

A rewrite is invisible to the client. A redirect would have changed the address in the browser.

</details>
