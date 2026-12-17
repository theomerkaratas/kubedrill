# Add a sidecar through a patch

There is a Kustomize project at `/course/kustomize-97` with a `base` and an `overlay` for Namespace `kx-side`. Add a second container `log-agent` with image `busybox:1.36` and command `sleep 1d` to Deployment `web`, in the overlay only. Apply it.

<details>
<summary>Hint</summary>

Containers are merged by name in a strategic merge patch.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-97/overlay/kustomization.yaml <<'EOF'
patches:
  - patch: |
      apiVersion: apps/v1
      kind: Deployment
      metadata:
        name: web
      spec:
        template:
          spec:
            containers:
              - name: log-agent
                image: busybox:1.36
                command: [sleep, 1d]
EOF
kubectl apply -k /course/kustomize-97/overlay
```

</details>
