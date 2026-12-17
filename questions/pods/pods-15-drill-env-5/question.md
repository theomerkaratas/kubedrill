# Drill: A Pod with an environment variable (5/5)

In Namespace `drpos15` create a Pod `bot` with image `nginx:1.27-alpine` and the environment variable `RETRIES=5`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drpos15 run bot --image=nginx:1.27-alpine --env=RETRIES=5
```

Try the next repetition without looking at the solution.

</details>
