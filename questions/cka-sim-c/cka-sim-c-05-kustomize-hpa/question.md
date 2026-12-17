# Replace a ConfigMap with an HPA

Application `catalog` used to be scaled by an external tool and now gets a HorizontalPodAutoscaler. It is deployed to Namespaces `catalog-staging` and `catalog-prod` with:

```text
kubectl kustomize /course/sim-c/5/catalog/staging | kubectl apply -f -
kubectl kustomize /course/sim-c/5/catalog/prod | kubectl apply -f -
```

Using the Kustomize config at `/course/sim-c/5/catalog`:

1. Remove the ConfigMap `scaling-schedule` completely, from the config and from the cluster
2. Add an HPA named `catalog` for the Deployment `catalog`, with min `1` and max `3` replicas, scaling at `80%` average CPU utilization
3. In prod the HPA should have max `7` replicas
4. Apply the changes to staging and prod

<details>
<summary>Hint</summary>

Removing something from a Kustomize config does not remove it from the cluster.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sim-c/5/catalog
cat > base/hpa.yaml <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: catalog
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: catalog}
  minReplicas: 1
  maxReplicas: 3
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 80}
EOF
rm base/configmap.yaml
sed -i 's/configmap.yaml/hpa.yaml/' base/kustomization.yaml
cat >> prod/kustomization.yaml <<'EOF'
patches:
  - target: {kind: HorizontalPodAutoscaler, name: catalog}
    patch: |
      - op: replace
        path: /spec/maxReplicas
        value: 7
EOF
for env in staging prod; do
  kubectl kustomize $env | kubectl apply -f -
  kubectl -n catalog-$env delete configmap scaling-schedule
done
```

</details>
