# Survive node maintenance

Application `payments-api` is running in Namespace `k-payments` from `/course/k25/overlays/prod`. Before the next node drain, production needs more protection. The other environments do not.

In the **prod overlay only**:

1. Run `2` replicas
2. Add a PodDisruptionBudget named `payments-api` which keeps at least `1` Pod with label `app: payments-api` available
3. Apply the overlay

<details>
<summary>Hint 1</summary>

An overlay can have resources of its own, next to the base.

</details>

<details>
<summary>Hint 2</summary>

Create `pdb.yaml` in the overlay and add it to `resources`. `kubectl create pdb --help` shows how to generate it.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k25/overlays/prod
cat > pdb.yaml <<EOF
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: payments-api
spec:
  minAvailable: 1
  selector:
    matchLabels:
      app: payments-api
EOF
cat > kustomization.yaml <<EOF
resources:
  - ../../base
  - pdb.yaml
namespace: k-payments
replicas:
  - name: payments-api
    count: 2
EOF

kubectl apply -k .
kubectl -n k-payments get deploy,pdb
```

An overlay can have resources of its own next to the base. `kubectl create pdb payments-api --selector=app=payments-api --min-available=1 --dry-run=client -o yaml` generates the manifest if you don't want to type it.

</details>
