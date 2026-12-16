# No traffic before it is ready

Application `catalog-api` is running in Namespace `k-catalog` from `/course/k23/overlays/prod`. During deployments, users get errors because Pods receive traffic too early.

1. Using a patch in the overlay, add a readiness probe to container `nginx`: HTTP GET on path `/` port `80`, every `5` seconds
2. Do not modify the base
3. Apply the change and make sure the rollout finishes

<details>
<summary>Hint 1</summary>

Write a partial Deployment which contains only the probe, and reference it as a patch.

</details>

<details>
<summary>Hint 2</summary>

Under the container named `nginx`: `readinessProbe` with `httpGet` (`path`, `port`) and `periodSeconds`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k23/overlays/prod
cat > probe.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalog-api
spec:
  template:
    spec:
      containers:
        - name: nginx
          readinessProbe:
            httpGet:
              path: /
              port: 80
            periodSeconds: 5
EOF
cat >> kustomization.yaml <<EOF
patches:
  - path: probe.yaml
EOF

kubectl diff -k . || true
kubectl apply -k .
kubectl -n k-catalog rollout status deployment/catalog-api
```

</details>
