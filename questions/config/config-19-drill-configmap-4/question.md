# Drill: Create a ConfigMap from literals (4/5)

In Namespace `drcog19` create a ConfigMap `log-env` with the key `LEVEL` set to `debug`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog19 create configmap log-env --from-literal=LEVEL=debug
```

Try the next repetition without looking at the solution.

</details>
