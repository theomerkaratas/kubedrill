# A route for one hostname

Create HTTPRoute `news` in `gateway-58` attached to Gateway `edge`, for hostname `news.kubedrill.local`, sending everything to Service `news` port `80`. Only the object is checked.

<details>
<summary>Hint</summary>

`spec.hostnames`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: news, namespace: gateway-58}
spec:
  parentRefs: [{name: edge}]
  hostnames: [news.kubedrill.local]
  rules: [{backendRefs: [{name: news, port: 80}]}]
YAML
```

</details>
