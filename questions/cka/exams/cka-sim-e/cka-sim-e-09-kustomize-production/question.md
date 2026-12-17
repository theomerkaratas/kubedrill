# A production overlay

A Kustomize base for an app is at `/course/sim-e/9/base`. Don't change anything in it.

Create the overlay `/course/sim-e/9/production` which deploys the base into Namespace `e-production` with `4` replicas and the label `tier: production` on the Deployment, and apply it. The Namespace exists.

<details>
<summary>Hint</summary>

A `kustomization.yaml` with `resources`, `namespace`, `replicas` and `labels`. Apply with `kubectl apply -k`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/sim-e/9/production
cat > /course/sim-e/9/production/kustomization.yaml <<'EOF'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
namespace: e-production
resources:
  - ../base
replicas:
  - name: landing
    count: 4
labels:
  - pairs:
      tier: production
EOF
kubectl apply -k /course/sim-e/9/production
kubectl -n e-production rollout status deployment landing --timeout=180s
```

</details>
