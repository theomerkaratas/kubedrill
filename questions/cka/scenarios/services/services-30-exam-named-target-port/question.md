# Named target port

The container of Deployment `api` in Namespace `dx-api` declares a port named `http`. Create Service `api` on port `8080` which forwards to that port **by its name**, so that a later port change needs no Service change.

<details>
<summary>Hint</summary>

`targetPort` can be a string.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: api, namespace: dx-api}
spec:
  selector: {app: api}
  ports: [{port: 8080, targetPort: http}]
EOF
```

</details>
