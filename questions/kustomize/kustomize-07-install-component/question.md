# Install a cluster component

A colleague prepared a status page component in `/course/k7/status-page`, including a `kustomization.yaml`. It is configured for Namespace `default`, but company policy says it must run in Namespace `k-monitoring`.

1. Change the Kustomize configuration so that everything is deployed into Namespace `k-monitoring`. The Namespace does not exist yet
2. Save the final rendered YAML to `/course/k7/final.yaml`
3. Install the component

<details>
<summary>Hint 1</summary>

Read the existing `kustomization.yaml` first. Note that setting a Namespace in Kustomize does not create that Namespace.

</details>

<details>
<summary>Hint 2</summary>

Change the `namespace:` field, render with `kubectl kustomize . -o <file>`, create the Namespace, then `kubectl apply -k .`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k7/status-page
cat kustomization.yaml
sed -i 's/^namespace: .*/namespace: k-monitoring/' kustomization.yaml

kubectl kustomize . -o /course/k7/final.yaml
kubectl create namespace k-monitoring
kubectl apply -k .
kubectl -n k-monitoring get all
```

The `namespace:` field sets the namespace on the resources. It does not create the Namespace.

</details>
