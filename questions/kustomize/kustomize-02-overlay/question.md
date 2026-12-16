# Create a production overlay

There is a Kustomize base in `/course/k2/base`. Production needs its own variant.

Create an overlay in `/course/k2/overlays/prod` which:

1. Uses the base
2. Deploys into the existing Namespace `k-prod`
3. Prefixes all resource names with `prod-`
4. Runs `3` replicas
5. Uses image tag `1.27-alpine`

Deploy the overlay. Do not modify the base.

<details>
<summary>Hint 1</summary>

An overlay is a `kustomization.yaml` which has the base under `resources`. Every requirement in the list has its own field.

</details>

<details>
<summary>Hint 2</summary>

`resources: [../../base]`, `namespace`, `namePrefix`, `replicas` and `images` with `newTag`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/k2/overlays/prod && cd /course/k2/overlays/prod
cat > kustomization.yaml <<EOF
resources:
  - ../../base
namespace: k-prod
namePrefix: prod-
replicas:
  - name: shop
    count: 3
images:
  - name: nginx
    newTag: 1.27-alpine
EOF

kubectl kustomize .
kubectl apply -k .
```

`replicas.name` is the original name, `shop`, not `prod-shop`.

</details>
