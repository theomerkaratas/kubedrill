# Fix manifests that use removed APIs

In `/course/ckad/deprecated-api` are two manifests, `cronjob.yaml` and `ingress.yaml`. Both fail to apply because they use API versions that no longer exist. Update the files so that they apply, and apply them. Keep the names, the schedule, the host, the path and the backend.

<details>
<summary>Hint 1</summary>

`kubectl api-resources | grep -i -E 'cronjob|ingress'`. An Ingress backend now has the form `service: {name: ..., port: {number: ...}}` and every path needs a `pathType`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's#batch/v1beta1#batch/v1#' /course/ckad/deprecated-api/cronjob.yaml
cat > /course/ckad/deprecated-api/ingress.yaml <<'YAML'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: docs
  namespace: ckad-deprecated-api
spec:
  rules:
    - host: docs.example.com
      http:
        paths:
          - path: /docs
            pathType: Prefix
            backend:
              service:
                name: docs
                port:
                  number: 80
YAML
kubectl apply -f /course/ckad/deprecated-api/cronjob.yaml -f /course/ckad/deprecated-api/ingress.yaml
```

</details>
