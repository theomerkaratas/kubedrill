# Drill: Create an HPA (2/5)

In Namespace `draug12` Deployment `api` exists. Create an HPA for it with **3 to 8 replicas**, targeting 70% CPU.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug12 autoscale deployment api --min=3 --max=8 --cpu=70%
```

Try the next repetition without looking at the solution.

</details>
