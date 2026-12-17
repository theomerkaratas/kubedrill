# CrashLoop from a typo in the command

Deployment `ticker` in Namespace `tx-cron` is in `CrashLoopBackOff`. Find the mistake and fix it, so that it keeps running.

<details>
<summary>Hint</summary>

`kubectl logs --previous`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-cron patch deploy ticker --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/command","value":["sleep","1d"]}]'
kubectl -n tx-cron rollout status deploy ticker --timeout=120s
```

</details>
