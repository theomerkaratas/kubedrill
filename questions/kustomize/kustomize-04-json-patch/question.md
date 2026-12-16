# Change a Service port

Application `reports` is deployed in Namespace `k-reports` from the overlay in `/course/k4/overlays/live`. A new load balancer expects the Service on port `8080`.

1. Change the port of Service `reports` from `80` to `8080` using an inline **JSON 6902 patch** in the overlay. The `targetPort` must stay `80`
2. Apply the overlay

<details>
<summary>Hint 1</summary>

A JSON patch says which operation to do at which path. It needs a `target` so Kustomize knows which object to patch.

</details>

<details>
<summary>Hint 2</summary>

`op: replace`, `path: /spec/ports/0/port`, under `patches` with `target: {kind: Service, name: ...}`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k4/overlays/live
cat >> kustomization.yaml <<EOF
patches:
  - target:
      kind: Service
      name: reports
    patch: |-
      - op: replace
        path: /spec/ports/0/port
        value: 8080
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-reports get svc
```

</details>
