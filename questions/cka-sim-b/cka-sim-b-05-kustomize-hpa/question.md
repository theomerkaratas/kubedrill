# Replace a ConfigMap with an HPA

Application `checkout` used to be scaled by an external tool and now gets a HorizontalPodAutoscaler. It is deployed to Namespaces `checkout-staging` and `checkout-prod` with:

```text
kubectl kustomize /course/sim-b/5/checkout/staging | kubectl apply -f -
kubectl kustomize /course/sim-b/5/checkout/prod | kubectl apply -f -
```

Using the Kustomize config at `/course/sim-b/5/checkout`:

1. Remove the ConfigMap `legacy-autoscaler` completely, from the config and from the cluster
2. Add an HPA named `checkout` for the Deployment `checkout`, with min `3` and max `6` replicas, scaling at `75%` average CPU utilization
3. In prod the HPA should have max `10` replicas
4. Apply the changes to staging and prod

<details>
<summary>Hint</summary>

Removing something from a Kustomize config does not remove it from the cluster.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sim-b/5/checkout
cat > base/hpa.yaml <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: checkout
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: checkout}
  minReplicas: 3
  maxReplicas: 6
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 75}
EOF
rm base/configmap.yaml
sed -i 's/configmap.yaml/hpa.yaml/' base/kustomization.yaml
cat >> prod/kustomization.yaml <<'EOF'
patches:
  - target: {kind: HorizontalPodAutoscaler, name: checkout}
    patch: |
      - op: replace
        path: /spec/maxReplicas
        value: 10
EOF
for env in staging prod; do
  kubectl kustomize $env | kubectl apply -f -
  kubectl -n checkout-$env delete configmap legacy-autoscaler
done
```

</details>
