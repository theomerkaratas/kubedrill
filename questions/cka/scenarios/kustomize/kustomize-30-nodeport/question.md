# Make it reachable from outside

Application `docs-site` is running in Namespace `k-docs` from `/course/k30/overlays/prod`. Its Service is of type `ClusterIP`.

1. Using a patch in the overlay, change the Service to type `NodePort` with node port `30930`
2. Do not modify the base
3. Apply the change

<details>
<summary>Hint 1</summary>

The base doesn't set a `type` on the Service at all, which matters for the JSON patch operation you choose.

</details>

<details>
<summary>Hint 2</summary>

Two `op: add` operations: `/spec/type` and `/spec/ports/0/nodePort`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k30/overlays/prod
cat >> kustomization.yaml <<EOF
patches:
  - target:
      kind: Service
      name: docs-site
    patch: |-
      - op: add
        path: /spec/type
        value: NodePort
      - op: add
        path: /spec/ports/0/nodePort
        value: 30930
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-docs get svc docs-site
```

`op: replace` fails if the field is not in the manifest, and this base does not set `type`. `op: add` works in both cases.

</details>
