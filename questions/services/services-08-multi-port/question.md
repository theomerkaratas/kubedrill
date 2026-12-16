# One Service, two ports

Create a Service `web` in Namespace `sv08` selecting `app=web`, with two ports:

- `http`: port `80` to `80`
- `metrics`: port `9090` to `9090`

<details>
<summary>Hint 1</summary>

Generate one with `kubectl create service clusterip web --tcp=80:80 --dry-run=client -o yaml` and add the second port.

</details>

<details>
<summary>Hint 2</summary>

Give both ports a `name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Service
metadata: {name: web, namespace: sv08}
spec:
  selector: {app: web}
  ports:
    - {name: http, port: 80, targetPort: 80}
    - {name: metrics, port: 9090, targetPort: 9090}
EOF
```

Without names the API server refuses the object, because it could not tell the two ports apart.

</details>
