# Slower, safer rollouts

Application `feed-web` is running in Namespace `k-feed` from `/course/k38/overlays/prod`.

1. Write a strategic merge patch into its own file in the overlay directory, which sets `minReadySeconds` to `10` and `revisionHistoryLimit` to `3`
2. Reference the file from the kustomization
3. Apply the change

<details>
<summary>Hint 1</summary>

Both fields sit directly under the Deployment's `spec`. `kubectl explain deploy.spec` lists them.

</details>

<details>
<summary>Hint 2</summary>

Write `apiVersion`, `kind`, `metadata.name` and the two fields into a file, then reference it with `patches: [{path: <file>}]`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k38/overlays/prod
cat > rollout.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: feed-web
spec:
  minReadySeconds: 10
  revisionHistoryLimit: 3
EOF
cat >> kustomization.yaml <<EOF
patches:
  - path: rollout.yaml
EOF

kubectl diff -k . || true
kubectl apply -k .
```

A strategic merge patch only needs enough to identify the object (`apiVersion`, `kind`, `metadata.name`) plus the fields you want to change. `kubectl explain deploy.spec` helps if you forget a field name.

</details>
