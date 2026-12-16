# Set the timezone

Application `billing-web` is running in Namespace `k-billing-web` from `/course/k37/overlays/prod`. Its container has no environment variables yet.

1. Using an **inline JSON patch** in the overlay, add the environment variable `TZ` with value `Europe/Istanbul` to the first container
2. Do not modify the base
3. Apply the change

<details>
<summary>Hint 1</summary>

The container has no `env` field yet, so your patch has to add the whole list.

</details>

<details>
<summary>Hint 2</summary>

`op: add`, `path: /spec/template/spec/containers/0/env`, and a `value` which is a list with one `name`/`value` item.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k37/overlays/prod
cat >> kustomization.yaml <<EOF
patches:
  - target:
      kind: Deployment
      name: billing-web
    patch: |-
      - op: add
        path: /spec/template/spec/containers/0/env
        value:
          - name: TZ
            value: Europe/Istanbul
EOF

kubectl kustomize .
kubectl apply -k .
```

The path ends in `/env` and the value is a whole list, because the container has no `env` yet. To append to a list that already exists, the path would end in `/env/-`.

</details>
