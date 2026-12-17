# Copy a value from one object to another

`/course/kz60/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz60`. Nothing is applied yet. Use a kustomize **replacement** so that the value of env var `MODE` becomes the name of the Service (`metadata.name` of Service `web`), then apply. Do not edit `deployment.yaml`.

<details>
<summary>Hint 1</summary>

The target path is `spec.template.spec.containers.[name=web].env.[name=MODE].value`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kz60/app/kustomization.yaml <<'EOF'
replacements:
  - source: {kind: Service, name: web, fieldPath: metadata.name}
    targets:
      - select: {kind: Deployment, name: web}
        fieldPaths:
          - spec.template.spec.containers.[name=web].env.[name=MODE].value
EOF
kubectl apply -k /course/kz60/app
```

`replacements` is the current way to do what the deprecated `vars` used to do.

</details>
