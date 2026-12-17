# Delete a resource in one environment

There is a Kustomize project at `/course/kustomize-95` with a `base` and an `overlay` for Namespace `kx-nosvc`. This environment must not have Service `web`. Remove it from the **overlay's output** without editing the base, then apply the overlay.

<details>
<summary>Hint</summary>

A strategic merge patch can contain `$patch: delete`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-95/overlay/kustomization.yaml <<'EOF'
patches:
  - patch: |
      $patch: delete
      apiVersion: v1
      kind: Service
      metadata:
        name: web
EOF
kubectl apply -k /course/kustomize-95/overlay
```

</details>
