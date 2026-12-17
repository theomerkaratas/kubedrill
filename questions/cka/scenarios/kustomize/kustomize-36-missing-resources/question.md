# Half an application

Application `orders-web` was deployed with `kubectl apply -k /course/k36` into Namespace `k-orders`. The Deployment is there, but the team says that other parts of the application are missing.

1. Find out which manifests in `/course/k36` are not being deployed, and why
2. Fix the kustomization and apply it again

<details>
<summary>Hint 1</summary>

Compare the files in the directory with what `kubectl kustomize .` outputs.

</details>

<details>
<summary>Hint 2</summary>

Kustomize doesn't pick up files on its own. Look at the `resources:` list.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k36
ls
cat kustomization.yaml
kubectl kustomize .
```

`service.yaml` and `configmap.yaml` are in the directory, but not listed under `resources`. Kustomize never picks up files on its own.

```bash
cat > kustomization.yaml <<EOF
namespace: k-orders
resources:
  - deployment.yaml
  - service.yaml
  - configmap.yaml
EOF

kubectl apply -k .
kubectl -n k-orders get deploy,svc,configmap
```

</details>
