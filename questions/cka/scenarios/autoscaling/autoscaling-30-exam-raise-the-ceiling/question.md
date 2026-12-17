# Raise the ceiling

HPA `basket` in Namespace `ux-bf` hits its maximum every evening. First write its **current** `maxReplicas` to `/course/autoscaling-30/old-max`, then raise the maximum to `15`.

<details>
<summary>Hint</summary>

jsonpath, then `kubectl patch` or `kubectl edit`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ux-bf get hpa basket -o jsonpath='{.spec.maxReplicas}' > /course/autoscaling-30/old-max
kubectl -n ux-bf patch hpa basket -p '{"spec":{"maxReplicas":15}}'
```

</details>
