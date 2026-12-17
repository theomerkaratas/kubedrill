# Drill: A Pod with an environment variable (4/5)

In Namespace `drpos14` create a Pod `ui` with image `nginx:1.27-alpine` and the environment variable `LANG_CODE=tr`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drpos14 run ui --image=nginx:1.27-alpine --env=LANG_CODE=tr
```

Try the next repetition without looking at the solution.

</details>
