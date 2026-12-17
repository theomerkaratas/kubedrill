# Drill: The Pods will not start (4/5)

In Namespace `drtrt29` the Pods of Deployment `web` never start. It should run `nginx:1.27-alpine`. Find the problem and fix it.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drtrt29 set image deployment/web '*=nginx:1.27-alpine'
kubectl -n drtrt29 rollout status deployment/web --timeout=120s
```

Try the next repetition without looking at the solution.

</details>
