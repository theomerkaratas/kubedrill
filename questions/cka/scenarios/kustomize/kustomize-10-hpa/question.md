# Introduce autoscaling

Application `checkout` has a base and two overlays in `/course/k10`. Both environments should get a HorizontalPodAutoscaler.

1. Add an `autoscaling/v2` HorizontalPodAutoscaler named `checkout` to the **base**. It targets Deployment `checkout`, with `minReplicas: 1`, `maxReplicas: 3` and an average CPU utilization of `70`
2. In the **prod** overlay only, raise `maxReplicas` to `6`
3. Deploy both overlays: `staging` goes to Namespace `k-checkout-staging`, `prod` to `k-checkout-prod`. Both are already configured

<details>
<summary>Hint 1</summary>

Put what both environments share into the base, and only the difference into the prod overlay.

</details>

<details>
<summary>Hint 2</summary>

Add `hpa.yaml` to the base's `resources`. In prod, a JSON patch with `op: replace` on `/spec/maxReplicas`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k10
cat > base/hpa.yaml <<EOF
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: checkout
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: checkout
  minReplicas: 1
  maxReplicas: 3
  metrics:
    - type: Resource
      resource:
        name: cpu
        target:
          type: Utilization
          averageUtilization: 70
EOF
sed -i '/- service.yaml/a\  - hpa.yaml' base/kustomization.yaml

cat >> overlays/prod/kustomization.yaml <<EOF
patches:
  - target:
      kind: HorizontalPodAutoscaler
      name: checkout
    patch: |-
      - op: replace
        path: /spec/maxReplicas
        value: 6
EOF

kubectl apply -k overlays/staging
kubectl apply -k overlays/prod
kubectl get hpa -A
```

</details>
