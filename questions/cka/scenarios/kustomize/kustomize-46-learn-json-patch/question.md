# Pointing at one exact field

`/course/k46` is deployed in Namespace `k46`: Deployment `web`, 1 replica, image `nginx:1.25-alpine`.

Using **one inline JSON patch** in `kustomization.yaml`, with two operations:

1. Replace the number of replicas with `2`
2. Replace the image of the first container with `nginx:1.27-alpine`

Work out both paths yourself from `deployment.yaml`, then apply.

<details>
<summary>Hint 1</summary>

Walk down `deployment.yaml` from the top and put a `/` between each step. The first item of a list is `0`.

</details>

<details>
<summary>Hint 2</summary>

Shape:

```yaml
patches:
  - target:
      kind: Deployment
      name: web
    patch: |
      - op: replace
        path: /spec/replicas
        value: 2
```

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k46
cat >> kustomization.yaml <<EOF
patches:
  - target:
      kind: Deployment
      name: web
    patch: |
      - op: replace
        path: /spec/replicas
        value: 2
      - op: replace
        path: /spec/template/spec/containers/0/image
        value: nginx:1.27-alpine
EOF

kubectl kustomize .
kubectl apply -k .
```

`/spec/template/spec/containers/0/image` reads as: spec, then template, then spec, then containers, then the first item, then its image. An inline patch needs a `target`, because the patch itself doesn't say which object it is for.

</details>
