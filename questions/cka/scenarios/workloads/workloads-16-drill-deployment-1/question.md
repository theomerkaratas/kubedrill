# Drill: Create a Deployment (1/5)

In Namespace `drwos16` create a Deployment `web` with image `nginx:1.27-alpine` and **3 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos16 create deployment web --image=nginx:1.27-alpine --replicas=3
```

Try the next repetition without looking at the solution.

</details>
