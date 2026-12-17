# Fix a policy that blocks everyone

Pods labelled `role=relay` in Namespace `npx-mail` can't reach the Pods labelled `app=smtp`, although NetworkPolicy `smtp-in` was written for exactly that. Fix the policy. Don't change any Pod labels.

<details>
<summary>Hint</summary>

Compare the labels on the Pods with the selectors in the policy.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n npx-mail patch netpol smtp-in --type=json -p '[{"op":"replace","path":"/spec/ingress/0/from/0/podSelector/matchLabels","value":{"role":"relay"}}]'
```

</details>
