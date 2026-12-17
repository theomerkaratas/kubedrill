# Expose an app externally as well

Deployment `handbook` in Namespace `docs-portal` is served inside the cluster by Service `handbook`. It must now also be reachable on port `30481` of every node.

Create a Service named `handbook-external` for that.

**Constraints**
- Do **not** modify Service `handbook`
- Do **not** modify Deployment `handbook`

<details>
<summary>Hint</summary>

`kubectl expose --dry-run=client -o yaml`, then add the `nodePort`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: handbook-external
  namespace: docs-portal
spec:
  type: NodePort
  selector: {app: handbook}
  ports:
    - port: 80
      targetPort: 80
      nodePort: 30481
EOF
```

</details>
