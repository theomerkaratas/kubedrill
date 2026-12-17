# The route that is attached to nothing

HTTPRoute `blog` in Namespace `gw27` never serves any traffic. The Gateway and the Service it should use both exist. Find what is wrong and fix the route.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

Compare `parentRefs` with `kubectl -n gw27 get gateways.gateway.networking.k8s.io`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: blog, namespace: gw27}
spec:
  parentRefs: [{name: web}]
  rules:
    - backendRefs: [{name: blog, port: 80}]
EOF
```

The route pointed at a Gateway called `wbe`. Nothing validates that a parent exists.

</details>
