# Use a Gateway from another Namespace

The platform team runs a Gateway `company` in Namespace `default`. Create an HTTPRoute `team-app` **in Namespace `gw24`** which attaches to it and sends traffic to Service `app` port `80`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

`namespace` is a field of the `parentRefs` item.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: team-app, namespace: gw24}
spec:
  parentRefs: [{name: company, namespace: default}]
  rules:
    - backendRefs: [{name: app, port: 80}]
EOF
```

Without `namespace`, Kubernetes would look for a Gateway called `company` in your own Namespace.

</details>
