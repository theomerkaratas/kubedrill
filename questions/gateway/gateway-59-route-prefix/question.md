# Send /api elsewhere

Create HTTPRoute `split` in `gateway-59` on Gateway `edge`: paths beginning with `/api` go to Service `api` port `8080`. Only the object is checked.

<details>
<summary>Hint</summary>

`type: PathPrefix`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: split, namespace: gateway-59}
spec:
  parentRefs: [{name: edge}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /api}}]
      backendRefs: [{name: api, port: 8080}]
YAML
```

</details>
