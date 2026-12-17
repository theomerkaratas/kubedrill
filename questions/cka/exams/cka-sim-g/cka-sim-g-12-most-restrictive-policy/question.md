# The most restrictive NetworkPolicy

Backend applications in Namespace `g-backend-api` must accept traffic from the frontend applications in Namespace `g-frontend`, and **not** from the databases in Namespace `g-databases`.

Three policies are in `/course/sim-g/12/`. Apply the most restrictive one that achieves this, and no other. Don't delete any existing policy.

<details>
<summary>Hint</summary>

Read each `from`. Think about what an empty selector matches, and whether two list items mean AND or OR.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f /course/sim-g/12/policy-b.yaml
```

</details>
