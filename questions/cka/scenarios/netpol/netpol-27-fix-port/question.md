# The policy looks right, the request times out

All Pods are in Namespace `np27` and have the label `app: <pod name>`. The check sends real traffic.

Policy `existing` is supposed to let `client` reach `api`, which listens on `8080` behind a Service on port 80. It does not work. Fix the policy.

<details>
<summary>Hint 1</summary>

Compare the port in the policy with the port the Pod listens on.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n np27 patch networkpolicy existing --type=json -p '[{"op":"replace","path":"/spec/ingress/0/ports/0/port","value":8080}]'
```

Writing the Service port into a NetworkPolicy is one of the most common mistakes.

</details>
