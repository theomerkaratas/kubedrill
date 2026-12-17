# Route by HTTP method

Create an HTTPRoute `writes` in Namespace `gw16`, attached to Gateway `web`, which sends `POST` requests to Service `ingest` port `80`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`method` is a field of a match.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: writes, namespace: gw16}
spec:
  parentRefs: [{name: web}]
  rules:
    - matches: [{method: POST}]
      backendRefs: [{name: ingest, port: 80}]
EOF
```

GET requests don't match this rule, and need another rule or route.

</details>
