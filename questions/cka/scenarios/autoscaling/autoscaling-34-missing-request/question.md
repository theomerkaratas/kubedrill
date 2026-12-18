# An HPA without a value

HPA `calc` in `autoscaling-34` targets CPU utilisation but never shows a value. Fix it by adding a CPU request of `80m` to Deployment `calc`.

<details>
<summary>Hint</summary>

`kubectl set resources`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n autoscaling-34 set resources deploy calc --requests=cpu=80m
kubectl -n autoscaling-34 rollout status deploy calc --timeout=180s
```

</details>
