# Scale on CPU automatically

Deployment `web` in Namespace `wl08` needs autoscaling:

1. Give its container a CPU request of `100m`
2. Create an HPA `web` for it: between `2` and `6` replicas, target average CPU `70%`

<details>
<summary>Hint 1</summary>

`kubectl set resources --help`

</details>

<details>
<summary>Hint 2</summary>

`kubectl autoscale deployment --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl08 set resources deploy/web --requests=cpu=100m
kubectl -n wl08 autoscale deploy web --min=2 --max=6 --cpu-percent=70
```

For the first minute `kubectl get hpa` shows `<unknown>` as the current value. After that metrics-server has measured the Pods and you see a percentage.

</details>
