# Drill: A Pod with an environment variable (2/5)

In Namespace `drpos12` create a Pod `api` with image `nginx:1.27-alpine` and the environment variable `PORT_NAME=http`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drpos12 run api --image=nginx:1.27-alpine --env=PORT_NAME=http
```

Try the next repetition without looking at the solution.

</details>
