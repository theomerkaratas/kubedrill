# A manifest that cannot be deployed

The manifest `/course/sim-k/11/app.yaml` should create Pod `ledger-app` in Namespace `k-ledger`, but it can't be deployed.

Fix it and deploy it, so that the Pod is running. **The existing limits must stay unchanged.**

<details>
<summary>Hint</summary>

Let `kubectl apply` tell you. A request may never be larger than its limit.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sim-k/11/app.yaml
sed -i 's/cpu: 400m # req/cpu: 100m # req/; s/memory: 512Mi # req/memory: 64Mi # req/' $f
kubectl apply -f $f
kubectl -n k-ledger wait --for=condition=Ready pod/ledger-app --timeout=180s
```

</details>
