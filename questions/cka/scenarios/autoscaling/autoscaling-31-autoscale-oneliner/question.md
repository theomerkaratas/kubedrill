# An HPA in one line

Create an HPA for Deployment `web` in `autoscaling-31`: between `2` and `7` replicas, target CPU utilisation `60%`.

<details>
<summary>Hint</summary>

`kubectl autoscale deploy --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n autoscaling-31 autoscale deploy web --min=2 --max=7 --cpu-percent=60
```

</details>
