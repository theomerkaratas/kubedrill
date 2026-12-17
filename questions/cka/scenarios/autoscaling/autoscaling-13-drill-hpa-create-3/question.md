# Drill: Create an HPA (3/5)

In Namespace `draug13` Deployment `cart` exists. Create an HPA for it with **1 to 4 replicas**, targeting 70% CPU.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n draug13 autoscale deployment cart --min=1 --max=4 --cpu=70%
```

Try the next repetition without looking at the solution.

</details>
