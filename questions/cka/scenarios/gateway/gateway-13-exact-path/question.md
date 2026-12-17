# Match a path exactly

Create an HTTPRoute `health` in Namespace `gw13`, attached to Gateway `web`, which sends **exactly** `/healthz` to Service `status` port `80`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`path: {type: Exact, value: /healthz}`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: health, namespace: gw13}
spec:
  parentRefs: [{name: web}]
  rules:
    - matches: [{path: {type: Exact, value: /healthz}}]
      backendRefs: [{name: status, port: 80}]
EOF
```

`/healthz/debug` would not match this route, which is usually what you want for a health endpoint.

</details>
