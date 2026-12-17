# It landed in the wrong Namespace

Application `invoice-api` was deployed from `/course/k28/overlays/prod`. It was supposed to run in Namespace `k-invoices`, which already exists, but the team cannot find it there.

1. Find out where the application is running and why
2. Fix the overlay, so that it deploys into `k-invoices`
3. Deploy it there, and remove the misplaced resources

<details>
<summary>Hint 1</summary>

Search all Namespaces for the app. Then think about the order: `kubectl delete -k` deletes what the kustomization renders at this moment.

</details>

<details>
<summary>Hint 2</summary>

Run `kubectl delete -k .` first, then add `namespace: k-invoices` to the kustomization and apply again.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get deploy -A | grep invoice-api     # it is in default
cd /course/k28/overlays/prod
cat kustomization.yaml                        # no namespace field

kubectl delete -k .                           # before the fix, this targets default
echo 'namespace: k-invoices' >> kustomization.yaml
kubectl apply -k .

kubectl get deploy,svc -A | grep invoice-api
```

The order matters. `kubectl delete -k` deletes what the kustomization renders **now**, so it is easiest to delete the old resources before changing the Namespace.

</details>
