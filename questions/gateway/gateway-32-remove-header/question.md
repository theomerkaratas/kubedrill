# Strip a header

Create an HTTPRoute `clean` in Namespace `gw32`, attached to Gateway `web`, sending traffic to Service `app` port `80` and **removing** the request header `x-internal-user`.

<details>
<summary>Hint 1</summary>

`remove` is a list of header names.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: clean, namespace: gw32}
spec:
  parentRefs: [{name: web}]
  rules:
    - filters:
        - type: RequestHeaderModifier
          requestHeaderModifier:
            remove: [x-internal-user]
      backendRefs: [{name: app, port: 80}]
EOF
```

Headers that your backend trusts should never be accepted from the internet. This is where you drop them.

</details>
