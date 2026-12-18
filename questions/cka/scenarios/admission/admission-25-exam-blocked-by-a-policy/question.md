# Deployment is rejected

Creating a Deployment `reports` (image `nginx:1.27-alpine`) in Namespace `jx-owner` is rejected. Find out what the cluster wants, and create the Deployment so that it is accepted. Don't touch any policy.

<details>
<summary>Hint</summary>

Just try it and read the error message.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: reports
  namespace: jx-owner
  labels: {owner: data}
spec:
  selector:
    matchLabels: {app: reports}
  template:
    metadata:
      labels: {app: reports}
    spec:
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
```

</details>
