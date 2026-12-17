# Drill: A Pod with an environment variable (1/5)

In Namespace `drpos11` create a Pod `web` with image `nginx:1.27-alpine` and the environment variable `COLOR=blue`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drpos11 run web --image=nginx:1.27-alpine --env=COLOR=blue
```

Try the next repetition without looking at the solution.

</details>
