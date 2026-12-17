# Do not scale down in a hurry

HPA `web` exists in Namespace `au01`. Make it wait `180` seconds before it scales **down**.

<details>
<summary>Hint 1</summary>

`kubectl -n au01 edit hpa web`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n au01 patch hpa web --type=merge -p '{"spec":{"behavior":{"scaleDown":{"stabilizationWindowSeconds":180}}}}'
```

Scaling up is unaffected and stays immediate.

</details>
