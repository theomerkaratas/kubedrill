# The policy allows too much

NetworkPolicy `billing` in `netpol-56` should allow only Pods labelled `role=cashier` **in Namespace `finance`**. As written, it allows far more. Fix it. Only the object is checked.

<details>
<summary>Hint</summary>

Merge the two `from` items into one.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n netpol-56 patch netpol billing --type=merge -p '{"spec":{"ingress":[{"from":[{"namespaceSelector":{"matchLabels":{"kubernetes.io/metadata.name":"finance"}},"podSelector":{"matchLabels":{"role":"cashier"}}}]}]}}'
```

</details>
