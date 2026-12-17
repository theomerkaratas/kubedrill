# Give a Deployment a high priority

Create PriorityClass `i-checkout-critical` with the value `750000`. Then change Deployment `pay-web` in Namespace `i-pay` so that its Pods use it.

<details>
<summary>Hint</summary>

`priorityClassName` belongs in the Pod template.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create priorityclass i-checkout-critical --value=750000
kubectl -n i-pay patch deployment pay-web -p '{"spec":{"template":{"spec":{"priorityClassName":"i-checkout-critical"}}}}'
kubectl -n i-pay rollout status deployment pay-web --timeout=180s
```

</details>
