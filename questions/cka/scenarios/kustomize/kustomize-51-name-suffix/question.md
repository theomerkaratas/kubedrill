# Add a suffix to every name

Edit `/course/kx51/app/kustomization.yaml` so that every resource name ends in `-blue`, then apply it to Namespace `kx51`.

<details>
<summary>Hint 1</summary>

One line: `nameSuffix`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kx51/app/kustomization.yaml <<'EOF'
nameSuffix: -blue
EOF
kubectl apply -n kx51 -k /course/kx51/app
```

The Deployment file still says `web`. Only the output changed.

</details>
