# Drill: Create a ConfigMap from literals (5/5)

In Namespace `drcog20` create a ConfigMap `geo-env` with the key `REGION` set to `eu`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog20 create configmap geo-env --from-literal=REGION=eu
```

Try the next repetition without looking at the solution.

</details>
