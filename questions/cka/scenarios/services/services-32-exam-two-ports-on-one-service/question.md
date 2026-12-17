# Two ports on one Service

Create Service `collector` in Namespace `dx-obs` for Pods labelled `app=collector` with two ports: `web` on 80 to 80, and `metrics` on 9100 to 9100.

<details>
<summary>Hint</summary>

With more than one port, every port needs a name.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: collector, namespace: dx-obs}
spec:
  selector: {app: collector}
  ports:
    - {name: web, port: 80, targetPort: 80}
    - {name: metrics, port: 9100, targetPort: 9100}
EOF
```

</details>
