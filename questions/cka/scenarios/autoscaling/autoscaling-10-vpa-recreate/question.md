# Let the VPA act

VPA `web` in Namespace `au10` has been recommending for a month and the numbers look right. Switch it to mode `Recreate`.

<details>
<summary>Hint 1</summary>

`kubectl -n au10 edit vpa web`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n au10 patch verticalpodautoscalers.autoscaling.k8s.io web --type=merge -p '{"spec":{"updatePolicy":{"updateMode":"Recreate"}}}'
```

Have more than one replica before you do this in production, because Pods will be evicted.

</details>
