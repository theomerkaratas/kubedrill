# Replicas that never get a node

Deployment `render` in Namespace `d-media` should run 2 replicas. No Pod has ever started.

1. Write the reason the scheduler gives into `/course/sim-d/3/reason` (the event message is fine)
2. Fix it. The application needs a quarter of a core and 128 mebibytes per Pod

<details>
<summary>Hint</summary>

`kubectl describe pod`. Read the units.

</details>

<details>
<summary>Show solution</summary>

```bash
for i in $(seq 30); do
  kubectl -n d-media get events --field-selector reason=FailedScheduling -o jsonpath='{.items[*].message}' > /course/sim-d/3/reason
  grep -qi insufficient /course/sim-d/3/reason && break
  sleep 2
done
kubectl -n d-media set resources deployment render --requests=cpu=250m,memory=128Mi --limits=cpu=500m,memory=256Mi
kubectl -n d-media rollout status deployment render --timeout=120s
```

</details>
