# Drill: Create an HPA (5/5)

In Namespace `draug15` Deployment `auth` exists. Create an HPA for it with **4 to 6 replicas**, targeting 70% CPU.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug15 autoscale deployment auth --min=4 --max=6 --cpu=70%
```

Try the next repetition without looking at the solution.

</details>
