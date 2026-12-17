# Drill: Create a ConfigMap from literals (3/5)

In Namespace `drcog18` create a ConfigMap `ui-env` with the key `THEME` set to `dark`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drcog18 create configmap ui-env --from-literal=THEME=dark
```

Try the next repetition without looking at the solution.

</details>
