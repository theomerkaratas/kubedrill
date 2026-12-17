# Attach to one listener only

Gateway `web` in Namespace `gw23` has listeners `public` and `internal`. Create an HTTPRoute `dashboard` which sends traffic to Service `dashboard` port `80` and is attached **only to the `internal` listener**.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`sectionName` goes into the `parentRefs` item.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: dashboard, namespace: gw23}
spec:
  parentRefs: [{name: web, sectionName: internal}]
  rules:
    - backendRefs: [{name: dashboard, port: 80}]
EOF
```

Without `sectionName`, the dashboard would also have been published on the public listener.

</details>
