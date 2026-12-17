# Copy live traffic to a new version

Create an HTTPRoute `shadow` in Namespace `gw21`, attached to Gateway `web`: traffic goes to Service `app` port `80`, and a copy of every request goes to Service `app-next` port `80`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

Filter type `RequestMirror`, with `requestMirror.backendRef` (singular).

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shadow, namespace: gw21}
spec:
  parentRefs: [{name: web}]
  rules:
    - filters:
        - type: RequestMirror
          requestMirror:
            backendRef: {name: app-next, port: 80}
      backendRefs: [{name: app, port: 80}]
EOF
```

You can watch how the new version behaves under real load, with no risk to users.

</details>
