# Start over with the defaults

Over the years, people have set all kinds of values on Release `feed-api` in Namespace `team-kite`. The team wants a clean state. The chart is in `/course/34/chart`.

1. Look at the values which are currently set
2. Upgrade the Release so that **all custom values are gone**, except that it runs `2` replicas

<details>
<summary>Hint 1</summary>

This is the opposite of `--reuse-values`.

</details>

<details>
<summary>Hint 2</summary>

`helm upgrade ... --reset-values --set replicaCount=2`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values feed-api -n team-kite

helm upgrade feed-api /course/34/chart -n team-kite --reset-values --set replicaCount=2

helm get values feed-api -n team-kite
```

`--reset-values` starts from the defaults of the chart and then applies what you pass now. `--reuse-values` starts from the values of the current Release. Know the difference for the exam.

</details>
