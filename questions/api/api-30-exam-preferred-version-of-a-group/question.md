# Preferred version of a group

Write the **preferred version** of the API group `autoscaling` (for example `v1`) to `/course/api-30/version`.

<details>
<summary>Hint</summary>

`kubectl get --raw /apis/autoscaling`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get --raw /apis/autoscaling | grep -o '"preferredVersion":{[^}]*}' | grep -o '"version":"[^"]*"' | cut -d'"' -f4 > /course/api-30/version
```

</details>
