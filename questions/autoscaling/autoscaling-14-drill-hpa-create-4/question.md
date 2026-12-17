# Drill: Create an HPA (4/5)

In Namespace `draug14` Deployment `search` exists. Create an HPA for it with **2 to 10 replicas**, targeting 70% CPU.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug14 autoscale deployment search --min=2 --max=10 --cpu=70%
```

Try the next repetition without looking at the solution.

</details>
