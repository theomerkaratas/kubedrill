# Someone edited production by hand

Deployment `gateway` in Namespace `k-drift` is managed with Kustomize from `/course/k18/overlays/prod`. During an incident last night, somebody changed it directly in the cluster and did not write down what they did.

1. **Before changing anything**, save the differences between the cluster and the overlay to `/course/k18/drift.diff`
2. Restore the cluster to the state described by the overlay
3. Do not modify any of the Kustomize files

<details>
<summary>Hint 1</summary>

The order matters here: once you apply, the evidence is gone. `kubectl` can compare a kustomization with the cluster.

</details>

<details>
<summary>Hint 2</summary>

`kubectl diff -k overlays/prod > drift.diff || true`, and only then `kubectl apply -k overlays/prod`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k18
kubectl diff -k overlays/prod > drift.diff || true
cat drift.diff

kubectl apply -k overlays/prod
kubectl diff -k overlays/prod && echo "no drift left"
```

`kubectl diff` exits with code `1` when there are differences, which is why `|| true` is used here. In the output, `-` lines are what is in the cluster now and `+` lines are what `apply` would change it to.

</details>
