# At most one Pod per minute

Configure HPA `web` in Namespace `au03` so that it removes **at most 1 Pod every 60 seconds**.

<details>
<summary>Hint 1</summary>

`behavior.scaleDown.policies` is a list.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n au03 patch hpa web --type=merge -p '{"spec":{"behavior":{"scaleDown":{"policies":[{"type":"Pods","value":1,"periodSeconds":60}]}}}}'
```

Going from 8 replicas to 2 now takes six minutes instead of one step.

</details>
