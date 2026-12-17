# Give up after 5 seconds

Create an HTTPRoute `reports` in Namespace `gw22`, attached to Gateway `web`, sending traffic to Service `reports` port `80` with a **request timeout of 5 seconds**.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`timeouts` is a field of the rule, next to `backendRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: reports, namespace: gw22}
spec:
  parentRefs: [{name: web}]
  rules:
    - timeouts: {request: 5s}
      backendRefs: [{name: reports, port: 80}]
EOF
```

Without a timeout, one slow backend can tie up connections for minutes.

</details>
