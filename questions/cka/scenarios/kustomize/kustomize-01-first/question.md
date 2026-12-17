# Make existing manifests deployable with Kustomize

A developer left two manifests in `/course/k1/`: a Deployment and a Service. They have no Namespace set.

1. Create a `kustomization.yaml` in `/course/k1/` which includes both manifests
2. It must deploy them into the existing Namespace `k-alpha`, without editing the two manifests
3. Deploy the application using Kustomize

<details>
<summary>Hint 1</summary>

Kustomize needs one file in the directory which lists the manifests it should handle.

</details>

<details>
<summary>Hint 2</summary>

Create `kustomization.yaml` with a `namespace:` field and a `resources:` list, then `kubectl apply -k .`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k1
cat > kustomization.yaml <<EOF
namespace: k-alpha
resources:
  - deployment.yaml
  - service.yaml
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-alpha get deploy,svc
```

</details>
