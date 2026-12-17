# Drill: Create a Deployment (5/5)

In Namespace `drwos20` create a Deployment `status` with image `nginx:1.27-alpine` and **5 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos20 create deployment status --image=nginx:1.27-alpine --replicas=5
```

Try the next repetition without looking at the solution.

</details>
