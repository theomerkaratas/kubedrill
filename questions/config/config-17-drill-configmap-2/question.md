# Drill: Create a ConfigMap from literals (2/5)

In Namespace `drcog17` create a ConfigMap `db-env` with the key `HOST` set to `postgres`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog17 create configmap db-env --from-literal=HOST=postgres
```

Try the next repetition without looking at the solution.

</details>
