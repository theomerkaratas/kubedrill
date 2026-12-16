# One base, two environments

There is a base in `/course/k42/base` with Deployment `web`, 1 replica. Create **two** overlays for it, both deploying into Namespace `k42`:

1. `/course/k42/overlays/dev`: name prefix `dev-`, nothing else
2. `/course/k42/overlays/prod`: name prefix `prod-`, `3` replicas
3. Apply both, and confirm you got two Deployments from one `deployment.yaml`

Do not edit the base.

<details>
<summary>Hint 1</summary>

From `overlays/dev`, the base is at `../../base`.

</details>

<details>
<summary>Hint 2</summary>

Fields: `namespace`, `namePrefix`, and for prod `replicas: [{name: web, count: 3}]`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k42
mkdir -p overlays/dev overlays/prod
cat > overlays/dev/kustomization.yaml <<EOF
resources: [../../base]
namespace: k42
namePrefix: dev-
EOF
cat > overlays/prod/kustomization.yaml <<EOF
resources: [../../base]
namespace: k42
namePrefix: prod-
replicas:
  - name: web
    count: 3
EOF

kubectl apply -k overlays/dev
kubectl apply -k overlays/prod
kubectl -n k42 get deployments
```

Note that `replicas` refers to `web`, the name **in the base**, even though the final object is called `prod-web`. You describe changes against what you start from.

</details>
