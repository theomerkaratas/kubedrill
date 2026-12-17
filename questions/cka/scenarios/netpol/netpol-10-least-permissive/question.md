# Choose carefully

Pod `frontend` in Namespace `np-front` needs to reach Pod `backend` in Namespace `np-back` on port `80`. Incoming traffic to `np-back` is denied by `default-deny-ingress`.

Three NetworkPolicies have been prepared in `/course/np10`. All of them would unblock the frontend.

1. Read them and apply **only the least permissive one** which still allows the required traffic
2. Do not edit the files and do not change or delete `default-deny-ingress`

<details>
<summary>Hint 1</summary>

For each file, write down who is allowed in: which Namespaces, which Pods, and whether the two are combined with AND or OR.

</details>

<details>
<summary>Hint 2</summary>

One accepts the right Pod label from any Namespace. One accepts any Pod from the right Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
cat /course/np10/*.yaml
kubectl get ns --show-labels
kubectl apply -f /course/np10/policy-2.yaml
```

- `policy-1` allows `app=frontend` Pods from **every** Namespace, including `np-guest`
- `policy-2` allows `app=frontend` Pods from `np-front` only
- `policy-3` uses OR: **every** Pod from `np-front`, plus `app=frontend` Pods in `np-back`

</details>
