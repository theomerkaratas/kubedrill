# Reusable component

There is a Kustomize project at `/course/kustomize-98` with a `base` and an `overlay` for Namespace `kx-comp`. Create a Kustomize **Component** in `/course/kustomize-98/components/debug` which generates a ConfigMap `debug` with `DEBUG=true` (no hash suffix). Include the component in the overlay and apply it.

<details>
<summary>Hint</summary>

`kind: Component`, `apiVersion: kustomize.config.k8s.io/v1alpha1`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/kustomize-98/components/debug
cat > /course/kustomize-98/components/debug/kustomization.yaml <<'EOF'
apiVersion: kustomize.config.k8s.io/v1alpha1
kind: Component
configMapGenerator:
  - name: debug
    literals: [DEBUG=true]
    options:
      disableNameSuffixHash: true
EOF
cat >> /course/kustomize-98/overlay/kustomization.yaml <<'EOF'
components:
  - ../components/debug
EOF
kubectl apply -k /course/kustomize-98/overlay
```

</details>
