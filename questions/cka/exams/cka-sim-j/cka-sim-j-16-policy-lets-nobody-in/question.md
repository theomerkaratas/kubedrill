# A NetworkPolicy that lets nobody in

Pod `vault-web` in Namespace `j-vault` is an nginx on port `80`, behind Service `vault-web`. NetworkPolicy `vault-web-policy` is meant to allow access **only** from Pod `auditor` in Namespace `j-office`, but at the moment nobody gets in.

Fix the NetworkPolicy. It must:

- apply to `vault-web`
- allow TCP port `80`
- allow traffic only from Pods with label `role=auditor` **in Namespace `j-office`**

Don't delete the policy.

<details>
<summary>Hint</summary>

Namespace and Pod selector in the *same* `from` item mean AND, in two items they mean OR. Every Namespace has the label `kubernetes.io/metadata.name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n j-vault patch networkpolicy vault-web-policy --type=merge -p '{"spec":{"ingress":[{"from":[{"namespaceSelector":{"matchLabels":{"kubernetes.io/metadata.name":"j-office"}},"podSelector":{"matchLabels":{"role":"auditor"}}}],"ports":[{"protocol":"TCP","port":80}]}]}}'
```

</details>
