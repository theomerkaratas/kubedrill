# Route by header

Create an HTTPRoute `beta` in Namespace `gw15`, attached to Gateway `web`, which sends requests carrying the header `x-env: canary` to Service `web-canary` port `80`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`matches[].headers` is a list of `name` and `value`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: beta, namespace: gw15}
spec:
  parentRefs: [{name: web}]
  rules:
    - matches:
        - headers: [{name: x-env, value: canary}]
      backendRefs: [{name: web-canary, port: 80}]
EOF
```

This lets testers try a new version on the production URL, without anyone else seeing it.

</details>
