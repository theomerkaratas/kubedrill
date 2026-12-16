# Two paths, two Services

Create an HTTPRoute `site` in Namespace `gw14`, attached to Gateway `web`, with two rules: prefix `/api` to Service `api` port `8080`, and prefix `/img` to Service `images` port `9000`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

Two items in `rules`, each with its own `matches` and `backendRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: site, namespace: gw14}
spec:
  parentRefs: [{name: web}]
  rules:
    - matches: [{path: {type: PathPrefix, value: /api}}]
      backendRefs: [{name: api, port: 8080}]
    - matches: [{path: {type: PathPrefix, value: /img}}]
      backendRefs: [{name: images, port: 9000}]
EOF
```

If both could match a request, the longer path wins, regardless of the order of the rules.

</details>
