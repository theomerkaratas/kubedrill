# Add a log sidecar

Deployment `processor` in Namespace `orders` writes its log to `/var/log/app/orders.log`, on a volume named `logs`, so `kubectl logs` shows nothing.

Add a container named `log-tail`, image `busybox:1.36`, which streams that file to its stdout.

**Constraints**
- Do **not** change anything about the existing container `main`
- Do **not** add another volume

<details>
<summary>Hint</summary>

`tail -F /var/log/app/orders.log`, with the existing volume mounted at the same path.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n orders patch deploy processor --type=json -p '[{"op":"add","path":"/spec/template/spec/containers/-","value":{"name":"log-tail","image":"busybox:1.36","command":["tail","-F","/var/log/app/orders.log"],"volumeMounts":[{"name":"logs","mountPath":"/var/log/app"}]}}]'
```

</details>
