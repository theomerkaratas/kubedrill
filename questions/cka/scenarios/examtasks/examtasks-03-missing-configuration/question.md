# Container will not start

Deployment `invoicer` in Namespace `billing` does not come up. The database team tells you the application must connect to host `postgres.internal`.

Bring the application up with that database host.

**Constraints**
- Do **not** modify or recreate Deployment `invoicer`
- Do **not** hardcode anything in the Pod template

<details>
<summary>Hint</summary>

Describe the Pod and read which object and which key it is waiting for.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n billing create configmap invoicer-config --from-literal=DB_HOST=postgres.internal
```

</details>
