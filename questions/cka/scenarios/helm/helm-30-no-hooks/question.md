# An urgent upgrade

Release `checkout` in Namespace `team-aquila` must be scaled to `3` replicas right now. The upgrade does not go through. The chart is in `/course/30/chart`. The database team has confirmed that no migration is needed for this change.

1. Get the Release to `3` replicas, without running any migration
2. Do not modify the chart

<details>
<summary>Hint 1</summary>

See which hooks the Release has. An upgrade can be told to skip them.

</details>

<details>
<summary>Hint 2</summary>

`helm get hooks <release> -n <ns>`, then `helm upgrade ... --no-hooks`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get hooks checkout -n team-aquila
cat /course/30/chart/templates/migrate.yaml

helm upgrade checkout /course/30/chart -n team-aquila \
  --set replicaCount=3 --no-hooks

helm history checkout -n team-aquila
kubectl -n team-aquila get deploy,jobs
```

`helm get hooks` shows the hooks of an installed Release. `--no-hooks` skips them for this one operation.

</details>
