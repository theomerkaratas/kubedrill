# Choose the least permissive policy

Namespace `npx-back` has a default deny policy. Pods `app=frontend` in Namespace `npx-front` must be able to reach Pods `app=backend` in `npx-back` on port 80. There are four candidate policies in `/course/netpol-46`. Apply **only the least permissive one** that does the job. Don't edit or delete existing policies.

<details>
<summary>Hint</summary>

Read all four before applying anything. Look for empty selectors and missing `ports`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f /course/netpol-46/policy-c.yaml
```

</details>
