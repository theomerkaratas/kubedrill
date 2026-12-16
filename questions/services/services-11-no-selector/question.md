# A Service for something that is not a Pod

A database runs outside the cluster on `10.50.0.9:5432`. In Namespace `sv11` create a Service `legacy` on port `5432` without a selector, and an EndpointSlice `legacy-1` that points it at that address.

<details>
<summary>Hint 1</summary>

apiVersion of EndpointSlice is `discovery.k8s.io/v1`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: Service
metadata: {name: legacy, namespace: sv11}
spec:
  ports: [{port: 5432}]
---
apiVersion: discovery.k8s.io/v1
kind: EndpointSlice
metadata:
  name: legacy-1
  namespace: sv11
  labels: {kubernetes.io/service-name: legacy}
addressType: IPv4
ports: [{port: 5432}]
endpoints: [{addresses: [10.50.0.9]}]
EOF
```

Pods can now connect to `legacy:5432` as if the database were in the cluster.

</details>
