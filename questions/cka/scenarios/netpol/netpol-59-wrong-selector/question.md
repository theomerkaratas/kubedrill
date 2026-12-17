# A policy that selects nothing

NetworkPolicy `cache-guard` in `netpol-59` is supposed to protect Pod `cache`, but it has no effect at all. Fix the policy. Do not relabel the Pod.

<details>
<summary>Hint</summary>

`kubectl get pod --show-labels`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n netpol-59 patch netpol cache-guard --type=merge -p '{"spec":{"podSelector":{"matchLabels":{"tier":"cache"}}}}'
```

</details>
