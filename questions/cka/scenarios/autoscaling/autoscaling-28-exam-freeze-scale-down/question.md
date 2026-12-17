# Freeze scale down

A campaign runs this week. HPA `landing` in Namespace `ux-promo` may keep scaling **up**, but must not scale **down** at all. Configure that without deleting the HPA or changing `minReplicas`.

<details>
<summary>Hint</summary>

A scale direction can be `Disabled`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ux-promo patch hpa landing --type=merge -p '{"spec":{"behavior":{"scaleDown":{"selectPolicy":"Disabled"}}}}'
```

</details>
