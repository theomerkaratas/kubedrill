# Autoscale the checkout page

Deployment `checkout-web` runs in Namespace `h-checkout`. Create a HorizontalPodAutoscaler for it, also named `checkout-web`, which keeps the average **CPU utilisation** at `65%` with a minimum of `3` and a maximum of `9` Pods.

<details>
<summary>Hint</summary>

`kubectl autoscale --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n h-checkout autoscale deployment checkout-web --cpu=65% --min=3 --max=9
```

</details>
