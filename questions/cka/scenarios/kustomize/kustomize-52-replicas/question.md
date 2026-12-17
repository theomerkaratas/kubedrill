# Change replicas without a patch

Make Deployment `web` from `/course/kx52/app` run `3` replicas in Namespace `kx52`, **without editing deployment.yaml**.

<details>
<summary>Hint 1</summary>

The field is called `replicas`, a list of `name` and `count`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kx52/app/kustomization.yaml <<'EOF'
replicas:
  - {name: web, count: 3}
EOF
kubectl apply -n kx52 -k /course/kx52/app
```

The base stays reusable for someone who wants a different number.

</details>
