# It works, and that is the problem

All Pods are in Namespace `np28` and have the label `app: <pod name>`. The check sends real traffic.

Policy `existing` should allow only `client` to reach `db`. But `stranger` can read the database too. Fix the policy so that only `client` gets in.

<details>
<summary>Hint 1</summary>

`kubectl -n np28 describe networkpolicy existing`, and count the rules.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n np28 patch networkpolicy existing --type=json -p '[{"op":"remove","path":"/spec/ingress/0/from/1"}]'
```

The second item in `from` was an empty `podSelector`. List items are ORed, so it let every Pod in.

</details>
