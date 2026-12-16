# Restart, restart, restart

The Pod of Deployment `mailer` in Namespace `ts-mail` is in `CrashLoopBackOff`. After its startup work the container is supposed to idle for one day.

Find the cause and fix it.

<details>
<summary>Hint 1</summary>

The container has already exited when you look at it. `kubectl logs --previous` shows the output of the last run.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n ts-mail edit deployment mailer` and read `command`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-mail logs deployment/mailer --previous 2>/dev/null || true

kubectl -n ts-mail get deployment mailer -o yaml | sed 's/slep 1d/sleep 1d/' | kubectl replace -f -
kubectl -n ts-mail rollout status deployment/mailer --timeout=150s
```

Exit code `127` means "command not found". `126` is "found, but not executable", `137` is usually an OOM kill.

</details>
