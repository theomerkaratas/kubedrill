# Service without a selector

A legacy system listens on `192.0.2.25:8443`. Create Service `mainframe` (port 443, **no selector**) in Namespace `dx-legacy` and an EndpointSlice `mainframe-1` which sends its traffic to that address and port.

<details>
<summary>Hint</summary>

The EndpointSlice is tied to the Service by the label `kubernetes.io/service-name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: mainframe, namespace: dx-legacy}
spec:
  ports: [{port: 443, targetPort: 8443}]
---
apiVersion: discovery.k8s.io/v1
kind: EndpointSlice
metadata:
  name: mainframe-1
  namespace: dx-legacy
  labels: {kubernetes.io/service-name: mainframe}
addressType: IPv4
ports: [{port: 8443}]
endpoints: [{addresses: [192.0.2.25]}]
EOF
```

</details>
