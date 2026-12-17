# Drill: Create a Deployment (2/5)

In Namespace `drwos17` create a Deployment `api` with image `nginx:1.27-alpine` and **2 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos17 create deployment api --image=nginx:1.27-alpine --replicas=2
```

Try the next repetition without looking at the solution.

</details>
