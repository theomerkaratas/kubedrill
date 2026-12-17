# JSON patch a Service port

There is a Kustomize project at `/course/kustomize-88` with a `base` and an `overlay` for Namespace `kx-port`. In this environment Service `web` must listen on port `8080` and forward to target port `80`. Use a patch in the overlay and apply it.

<details>
<summary>Hint</summary>

A patch can be a list of `op`/`path`/`value` with a `target`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-88/overlay/kustomization.yaml <<'EOF'
patches:
  - target: {kind: Service, name: web}
    patch: |
      - op: replace
        path: /spec/ports/0/port
        value: 8080
      - op: add
        path: /spec/ports/0/targetPort
        value: 80
EOF
kubectl apply -k /course/kustomize-88/overlay
```

</details>
