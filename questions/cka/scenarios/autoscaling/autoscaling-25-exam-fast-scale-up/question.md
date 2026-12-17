# Fast scale up

Before a ticket sale, HPA `tickets` in Namespace `ux-flash` must be able to react quickly: **no** stabilization window when scaling up, and allow adding `100`% of the current replicas every `15` seconds.

<details>
<summary>Hint</summary>

`behavior.scaleUp` with a `Percent` policy.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ux-flash patch hpa tickets --type=merge -p '{"spec":{"behavior":{"scaleUp":{"stabilizationWindowSeconds":0,"policies":[{"type":"Percent","value":100,"periodSeconds":15}]}}}}'
```

</details>
