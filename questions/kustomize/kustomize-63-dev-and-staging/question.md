# Two environments side by side

`/course/kz63/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz63`. Nothing is applied yet. Create two overlays, `/course/kz63/dev` and `/course/kz63/staging`. `dev` adds the name suffix `-dev` and keeps 1 replica. `staging` adds the suffix `-staging` and runs 3 replicas. Apply both.

<details>
<summary>Hint 1</summary>

`nameSuffix` and `replicas`. In `replicas`, use the name from the base.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir /course/kz63/dev /course/kz63/staging
cat > /course/kz63/dev/kustomization.yaml <<'EOF'
resources: [../app]
nameSuffix: -dev
EOF
cat > /course/kz63/staging/kustomization.yaml <<'EOF'
resources: [../app]
nameSuffix: -staging
replicas:
  - {name: web, count: 3}
EOF
kubectl apply -k /course/kz63/dev
kubectl apply -k /course/kz63/staging
```

`replicas` refers to `web`, the name **before** the suffix is added.

</details>
