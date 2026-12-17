# From Ingress to HTTPRoute

Team `docs` is replacing its Ingress with the Gateway API. The old Ingress is at `/course/sim-c/13/ingress.yaml`, and a Gateway `docs-gateway` already exists in Namespace `project-docs`.

1. Create an HTTPRoute `docs-router` in Namespace `project-docs`, attached to that Gateway, which replicates the routes and the host of the old Ingress
2. Extend it with path `/preview`, which forwards to Service `beta` if the header `x-channel` is exactly `beta`, and to Service `stable` otherwise

This lab has the Gateway API resources but no controller, so the objects are checked and no traffic is routed.

<details>
<summary>Hint</summary>

A rule with a header match and a path match is more specific than a rule with only the path.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: docs-router, namespace: project-docs}
spec:
  parentRefs:
    - name: docs-gateway
  hostnames: ["docs.example.test"]
  rules:
    - matches: [{path: {type: PathPrefix, value: /stable}}]
      backendRefs: [{name: stable, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /beta}}]
      backendRefs: [{name: beta, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /preview}, headers: [{type: Exact, name: x-channel, value: beta}]}]
      backendRefs: [{name: beta, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /preview}}]
      backendRefs: [{name: stable, port: 80}]
EOF
```

</details>
