# Create an HTTPRoute

Create an HTTPRoute `cart` in Namespace `gw12`:

- attached to Gateway `web`
- for hostname `shop.example.com`
- path prefix `/cart` goes to Service `cart` port `80`

<details>
<summary>Hint 1</summary>

The lesson before the task has almost the whole spec.

</details>

<details>
<summary>Hint 2</summary>

apiVersion `gateway.networking.k8s.io/v1`, kind `HTTPRoute`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: cart, namespace: gw12}
spec:
  parentRefs: [{name: web}]
  hostnames: [shop.example.com]
  rules:
    - matches: [{path: {type: PathPrefix, value: /cart}}]
      backendRefs: [{name: cart, port: 80}]
EOF
```

Note the wording differs from Ingress: `PathPrefix` here, `Prefix` there.

</details>
