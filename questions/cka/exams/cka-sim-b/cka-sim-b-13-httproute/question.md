# From Ingress to HTTPRoute

Team `media` is replacing its Ingress with the Gateway API. The old Ingress is at `/course/sim-b/13/ingress.yaml`, and a Gateway `media-gateway` already exists in Namespace `project-media`.

1. Create an HTTPRoute `media-router` in Namespace `project-media`, attached to that Gateway, which replicates the routes and the host of the old Ingress
2. Extend it with path `/play`, which forwards to Service `audio` if the header `x-format` is exactly `audio`, and to Service `video` otherwise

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
metadata: {name: media-router, namespace: project-media}
spec:
  parentRefs:
    - name: media-gateway
  hostnames: ["media.example.test"]
  rules:
    - matches: [{path: {type: PathPrefix, value: /video}}]
      backendRefs: [{name: video, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /audio}}]
      backendRefs: [{name: audio, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /play}, headers: [{type: Exact, name: x-format, value: audio}]}]
      backendRefs: [{name: audio, port: 80}]
    - matches: [{path: {type: PathPrefix, value: /play}}]
      backendRefs: [{name: video, port: 80}]
EOF
```

</details>
