# Drill: Create a ConfigMap from literals (1/5)

In Namespace `drcog16` create a ConfigMap `app-env` with the key `MODE` set to `production`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog16 create configmap app-env --from-literal=MODE=production
```

Try the next repetition without looking at the solution.

</details>
