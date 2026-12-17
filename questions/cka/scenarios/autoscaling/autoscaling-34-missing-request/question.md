# An HPA that cannot compute

HPA `calc` in `autoscaling-34` targets CPU utilisation, but Deployment `calc` sets no CPU request, so no percentage can ever be computed. Add a request of `80m`.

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
