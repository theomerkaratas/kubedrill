# More capacity

Application `queue-web` is running in Namespace `k-queue` from `/course/k31/overlays/prod`, with one replica.

1. Scale it to `4` replicas using the `replicas` field of the kustomization. No patch, and no `kubectl scale`
2. Do not modify the base
3. Apply the change

<details>
<summary>Hint 1</summary>

Changing the replica count is so common that Kustomize has a field for it.

</details>

<details>
<summary>Hint 2</summary>

`replicas:` with a list item of `name` and `count`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k31/overlays/prod
cat >> kustomization.yaml <<EOF
replicas:
  - name: queue-web
    count: 4
EOF

kubectl kustomize . | grep replicas
kubectl apply -k .
kubectl -n k-queue get deploy
```

</details>
