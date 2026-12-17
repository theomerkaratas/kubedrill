# Drill: Create a Deployment (3/5)

In Namespace `drwos18` create a Deployment `cart` with image `nginx:1.27-alpine` and **4 replicas**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos18 create deployment cart --image=nginx:1.27-alpine --replicas=4
```

Try the next repetition without looking at the solution.

</details>
