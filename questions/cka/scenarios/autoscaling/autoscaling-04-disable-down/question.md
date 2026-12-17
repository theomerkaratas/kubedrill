# Never scale down

During a sale, HPA `web` in Namespace `au04` may add Pods but must **not remove any**. Configure that without deleting the HPA.

<details>
<summary>Hint 1</summary>

`behavior.scaleDown.selectPolicy`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n au04 patch hpa web --type=merge -p '{"spec":{"behavior":{"scaleDown":{"selectPolicy":"Disabled"}}}}'
```

After the sale you remove the line again.

</details>
