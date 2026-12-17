# Change the Service type

There is a Kustomize project at `/course/kustomize-89` with a `base` and an `overlay` for Namespace `kx-np`. This environment needs Service `web` as type `NodePort` on node port `31777`. Implement it in the overlay and apply it.

<details>
<summary>Hint</summary>

Patch `/spec/type` and `/spec/ports/0/nodePort`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-89/overlay/kustomization.yaml <<'EOF'
patches:
  - target: {kind: Service, name: web}
    patch: |
      - op: add
        path: /spec/type
        value: NodePort
      - op: add
        path: /spec/ports/0/nodePort
        value: 31777
EOF
kubectl apply -k /course/kustomize-89/overlay
```

</details>
