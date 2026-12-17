# Two HPAs, one Deployment

Deployment `app` in `autoscaling-40` is targeted by two HPAs which fight each other. Keep the one that allows up to `12` replicas and delete the other.

<details>
<summary>Hint</summary>

`kubectl get hpa`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n autoscaling-40 delete hpa app-old
```

</details>
