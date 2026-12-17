# Pending in the sandbox

Application `render` was deployed to Namespace `k-sandbox` from `/course/k24/overlays/sandbox`, but its Pod never starts.

1. Find out why the Pod is `Pending`
2. The cause is correct for production, so the base must not change. Fix it **in the sandbox overlay** with a JSON patch
3. Apply the change and make sure the Pod is running

<details>
<summary>Hint 1</summary>

`kubectl describe pod` tells you why the scheduler can't place the Pod. JSON patches have more operations than `replace`.

</details>

<details>
<summary>Hint 2</summary>

`op: remove` with `path: /spec/template/spec/nodeSelector`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n k-sandbox describe pod -l app=render | tail -5
```

The base has `nodeSelector: {disk: nvme}` and no node has that label. A JSON patch can remove the field:

```bash
cd /course/k24/overlays/sandbox
cat >> kustomization.yaml <<EOF
patches:
  - target:
      kind: Deployment
      name: render
    patch: |-
      - op: remove
        path: /spec/template/spec/nodeSelector
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-sandbox rollout status deployment/render
```

</details>
