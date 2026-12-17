# Drill: Create an HPA (1/5)

In Namespace `draug11` Deployment `web` exists. Create an HPA for it with **2 to 5 replicas**, targeting 70% CPU.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug11 autoscale deployment web --min=2 --max=5 --cpu=70%
```

Try the next repetition without looking at the solution.

</details>
