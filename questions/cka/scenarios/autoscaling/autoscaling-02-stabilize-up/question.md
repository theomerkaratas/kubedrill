# Do not scale up on a spike

HPA `web` in Namespace `au02` reacts to every short spike. Make it wait `60` seconds before it scales **up**.

<details>
<summary>Hint 1</summary>

`spec.behavior.scaleUp`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n au02 patch hpa web --type=merge -p '{"spec":{"behavior":{"scaleUp":{"stabilizationWindowSeconds":60}}}}'
```

Use this carefully: while it waits, real users may be waiting too.

</details>
