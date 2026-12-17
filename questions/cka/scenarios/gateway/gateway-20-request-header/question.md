# Add a header on the way in

Create an HTTPRoute `tagged` in Namespace `gw20`, attached to Gateway `web`, which sends everything to Service `app` port `80` and **adds** the request header `x-routed-by: kubedrill`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

Filter type `RequestHeaderModifier`, with `add`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: tagged, namespace: gw20}
spec:
  parentRefs: [{name: web}]
  rules:
    - filters:
        - type: RequestHeaderModifier
          requestHeaderModifier:
            add: [{name: x-routed-by, value: kubedrill}]
      backendRefs: [{name: app, port: 80}]
EOF
```

`add` appends a value if the header already exists, `set` replaces it.

</details>
