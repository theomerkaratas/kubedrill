# Liveness probe kills a slow starter

Container `erp` of Deployment `erp` in Namespace `tx-erp` needs about 40 seconds to start, and is killed by its liveness probe before that. Add a **startup probe** which gives it up to 120 seconds. Keep the liveness probe as it is.

<details>
<summary>Hint</summary>

`startupProbe` with `failureThreshold` times `periodSeconds` = 120.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-erp patch deploy erp --type=json -p '[{"op":"add","path":"/spec/template/spec/containers/0/startupProbe","value":{"exec":{"command":["test","-f","/tmp/up"]},"periodSeconds":5,"failureThreshold":24}}]'
kubectl -n tx-erp rollout status deploy erp --timeout=200s
```

</details>
