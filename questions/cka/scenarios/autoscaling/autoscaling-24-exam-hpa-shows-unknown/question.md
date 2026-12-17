# HPA shows unknown

HPA `quotes` in Namespace `ux-api` shows `<unknown>` as its current CPU value, although metrics-server is running. Fix the cause in the **Deployment**, using a CPU request of `100m`. It can take a minute until the HPA shows a value.

<details>
<summary>Hint</summary>

Utilization is a percentage **of what**?

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ux-api set resources deploy quotes --requests=cpu=100m
kubectl -n ux-api rollout status deploy quotes --timeout=120s
for i in $(seq 15); do kubectl -n ux-api get hpa quotes -o jsonpath='{.status.currentMetrics[0].resource.current.averageUtilization}' | grep -q . && break; sleep 10; done
```

</details>
