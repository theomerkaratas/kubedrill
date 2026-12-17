# Replace a ConfigMap with an HPA

Application `edge-proxy` used to be scaled by an external tool and now gets a HorizontalPodAutoscaler. It is deployed to Namespaces `edge-proxy-staging` and `edge-proxy-prod` with:

```text
kubectl kustomize /course/sim-a/5/edge-proxy/staging | kubectl apply -f -
kubectl kustomize /course/sim-a/5/edge-proxy/prod | kubectl apply -f -
```

Using the Kustomize config at `/course/sim-a/5/edge-proxy`:

1. Remove the ConfigMap `external-scaler-config` completely, from the config and from the cluster
2. Add an HPA named `edge-proxy` for the Deployment `edge-proxy`, with min `2` and max `5` replicas, scaling at `60%` average CPU utilization
3. In prod the HPA should have max `8` replicas
4. Apply the changes to staging and prod

<details>
<summary>Hint</summary>

Removing something from a Kustomize config does not remove it from the cluster.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sim-a/5/edge-proxy
cat > base/hpa.yaml <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: edge-proxy
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: edge-proxy}
  minReplicas: 2
  maxReplicas: 5
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 60}
EOF
rm base/configmap.yaml
sed -i 's/configmap.yaml/hpa.yaml/' base/kustomization.yaml
cat >> prod/kustomization.yaml <<'EOF'
patches:
  - target: {kind: HorizontalPodAutoscaler, name: edge-proxy}
    patch: |
      - op: replace
        path: /spec/maxReplicas
        value: 8
EOF
for env in staging prod; do
  kubectl kustomize $env | kubectl apply -f -
  kubectl -n edge-proxy-$env delete configmap external-scaler-config
done
```

</details>
