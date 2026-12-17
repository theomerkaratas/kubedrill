# Ask for recommendations only

Create a VPA `web` in Namespace `au09` for Deployment `web` which **only calculates recommendations** and changes nothing.

<details>
<summary>Hint 1</summary>

Quote `"Off"`, or YAML reads it as the boolean false.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: autoscaling.k8s.io/v1
kind: VerticalPodAutoscaler
metadata: {name: web, namespace: au09}
spec:
  targetRef: {apiVersion: apps/v1, kind: Deployment, name: web}
  updatePolicy: {updateMode: "Off"}
EOF
```

This is the safe way to find out what an app should request.

</details>
