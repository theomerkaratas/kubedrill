# Publish an application on a node port

Deployment `site` in Namespace `ckad-nodeport` runs nginx Pods on port 80. Create a Service `site-np` of type `NodePort` with port `80` that uses the node port **30080**.

<details>
<summary>Hint 1</summary>

`kubectl expose --type=NodePort` picks a random port. Change it afterwards, or write the YAML yourself.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: site-np
  namespace: ckad-nodeport
spec:
  type: NodePort
  selector:
    app: site
  ports:
    - port: 80
      targetPort: 80
      nodePort: 30080
YAML
```

</details>
