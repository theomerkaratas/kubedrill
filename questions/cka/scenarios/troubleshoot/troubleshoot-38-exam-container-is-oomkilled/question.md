# Container keeps restarting

Pod `report` of Deployment `report` in Namespace `tx-report` keeps restarting. The application needs about `60Mi` of memory. Find the cause and fix the Deployment with a memory limit of `128Mi`.

<details>
<summary>Hint</summary>

Look at `Last State` in `kubectl describe pod`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-report patch deploy report --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/resources/limits/memory","value":"128Mi"}]'
kubectl -n tx-report rollout status deploy report --timeout=120s
```

</details>
