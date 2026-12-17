# Patch several Deployments at once

The store in `/course/k16` consists of three Deployments, running in Namespace `k-store` from `/course/k16/overlays/prod`. Two of them have the label `tier=backend`.

1. All Deployments with label `tier=backend` must run `2` replicas
2. Use **one** patch which selects the Deployments by that label. New backend Deployments added later should be covered automatically
3. The frontend must stay at `1` replica. Do not modify the base
4. Apply the change

<details>
<summary>Hint 1</summary>

A patch `target` doesn't have to select by name.

</details>

<details>
<summary>Hint 2</summary>

`target: {kind: Deployment, labelSelector: tier=backend}` with a JSON patch on `/spec/replicas`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k16/overlays/prod
kubectl -n k-store get deploy --show-labels

cat >> kustomization.yaml <<EOF
patches:
  - target:
      kind: Deployment
      labelSelector: tier=backend
    patch: |-
      - op: replace
        path: /spec/replicas
        value: 2
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-store get deploy
```

A patch `target` can select by `kind`, `name`, `namespace`, `labelSelector` and `annotationSelector`. The `replicas` field of a kustomization would work too, but it needs every Deployment listed by name.

</details>
