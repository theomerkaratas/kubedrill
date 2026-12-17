# Freeze scaling up

During a billing freeze, HPA `jobs` in `autoscaling-36` may scale down but must **not scale up** at all. Configure that.

<details>
<summary>Hint</summary>

`behavior.scaleUp.selectPolicy`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n autoscaling-36 patch hpa jobs --type=merge -p '{"spec":{"behavior":{"scaleUp":{"selectPolicy":"Disabled"}}}}'
```

</details>
