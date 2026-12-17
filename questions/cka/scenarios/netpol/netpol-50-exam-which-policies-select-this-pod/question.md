# Which policies select this Pod

Namespace `npx-audit` has several NetworkPolicies. Write the names of **all policies that apply to Pod `checkout`** into `/course/netpol-50/policies`, one name per line, sorted alphabetically.

<details>
<summary>Hint</summary>

Compare each `podSelector` with `kubectl get pod checkout --show-labels`. An empty selector matches every Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n npx-audit get pod checkout --show-labels
kubectl -n npx-audit get netpol
printf 'all-pods\npay-egress\nweb-tier\n' > /course/netpol-50/policies
```

</details>
