# The policy is correct, something else is not

Policy `existing` in Namespace `np29` should let Pod `job` from Namespace `np29-pay` reach Pod `api`. It times out. The policy has been reviewed and **must not be changed**. Fix the cause.

<details>
<summary>Hint 1</summary>

Read the selector in the policy, then look at the labels of Namespace `np29-pay`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label namespace np29-pay team=payments
```

The selector was fine. It just matched zero Namespaces, and Kubernetes does not warn about that.

</details>
