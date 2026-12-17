# A ConfigMap from an env file

`/course/kz61/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz61`. Nothing is applied yet. Generate a ConfigMap named exactly `settings` (no hash suffix) from the file `/course/kz61/app/app.env`, and apply.

<details>
<summary>Hint 1</summary>

`envs:`, plus `options.disableNameSuffixHash`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kz61/app/kustomization.yaml <<'EOF'
configMapGenerator:
  - name: settings
    envs: [app.env]
    options:
      disableNameSuffixHash: true
EOF
kubectl apply -k /course/kz61/app
```

With `files:` instead of `envs:` you would have got one key called `app.env`.

</details>
