# An API that crashes on start

Deployment `billing-api` in Namespace `d-billing` has been in `CrashLoopBackOff` since the last change.

1. Save the log output of the failing container into `/course/sim-d/1/crash.log`
2. Fix the Deployment so that its Pod is running and ready. It must keep using image `busybox:1.36`

<details>
<summary>Hint</summary>

`kubectl logs --previous`. Compare what the container expects with what it is given.

</details>

<details>
<summary>Show solution</summary>

```bash
for i in $(seq 40); do
  pod=$(kubectl -n d-billing get pod -l app=billing-api -o name | head -1)
  kubectl -n d-billing logs "$pod" > /course/sim-d/1/crash.log 2>/dev/null || true
  grep -q LISTEN_PORT /course/sim-d/1/crash.log && break
  kubectl -n d-billing logs "$pod" --previous > /course/sim-d/1/crash.log 2>/dev/null || true
  grep -q LISTEN_PORT /course/sim-d/1/crash.log && break
  sleep 3
done
kubectl -n d-billing set env deployment billing-api LISTEN_PORT=8080
kubectl -n d-billing rollout status deployment billing-api --timeout=120s
```

</details>
