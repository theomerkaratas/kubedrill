# Release a canary

Deployment `catalogue-v1` in Namespace `catalogue` runs 4 Pods behind Service `catalogue`.

Release a canary: create Deployment `catalogue-v2` with image `nginx:1.29-alpine`, so that the Service has **4 Pods in total, 3 of v1 and 1 of v2**.

**Constraints**
- Do **not** modify Service `catalogue`
- Do **not** change the image of `catalogue-v1`

<details>
<summary>Hint</summary>

Read the Service selector first: the new Pods must match it, but the two Deployments still need different selectors.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n catalogue scale deploy catalogue-v1 --replicas=3
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalogue-v2
  namespace: catalogue
spec:
  replicas: 1
  selector:
    matchLabels: {app: catalogue, version: v2}
  template:
    metadata:
      labels: {app: catalogue, version: v2}
    spec:
      containers:
        - name: main
          image: nginx:1.29-alpine
EOF
```

</details>
