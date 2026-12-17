# Drill: A Pod with an environment variable (3/5)

In Namespace `drpos13` create a Pod `job` with image `nginx:1.27-alpine` and the environment variable `STAGE=test`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drpos13 run job --image=nginx:1.27-alpine --env=STAGE=test
```

Try the next repetition without looking at the solution.

</details>
