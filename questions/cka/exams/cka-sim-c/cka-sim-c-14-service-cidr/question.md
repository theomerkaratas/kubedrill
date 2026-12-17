# Add a Service IP range

The cluster needs a second range of Service IPs.

1. Create a Pod `crane-web` with image `httpd:2-alpine` in Namespace `project-crane`
2. Add a ServiceCIDR `extra-range` with the range `10.150.0.0/24`
3. Create a ClusterIP Service `crane-svc` on port `80` for that Pod, with the fixed cluster IP `10.150.0.42` from the new range

<details>
<summary>Hint</summary>

Search the docs for *Extend Service IP Ranges*. It is a normal API object.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: ServiceCIDR
metadata: {name: extra-range}
spec:
  cidrs: ["10.150.0.0/24"]
EOF
kubectl wait --for=condition=Ready servicecidr/extra-range --timeout=60s
kubectl -n project-crane run crane-web --image=httpd:2-alpine
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: crane-svc, namespace: project-crane}
spec:
  clusterIP: 10.150.0.42
  selector: {run: crane-web}
  ports: [{port: 80}]
EOF
```

</details>
