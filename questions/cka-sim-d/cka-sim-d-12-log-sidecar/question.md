# A sidecar for a log file

Deployment `orders` in Namespace `d-orders` writes its log to the file `/var/log/app/orders.log` instead of stdout.

Add a container named `logs` with image `busybox:1.36` which streams that file to its stdout, so that `kubectl logs ... -c logs` shows the application log. Share the directory through an `emptyDir` volume. Keep the existing container and its command as they are.

<details>
<summary>Hint</summary>

Both containers mount the same volume at `/var/log/app`. `tail -F` waits for the file.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n d-orders patch deployment orders --type=json -p '[
 {"op":"add","path":"/spec/template/spec/volumes","value":[{"name":"logs","emptyDir":{}}]},
 {"op":"add","path":"/spec/template/spec/containers/0/volumeMounts","value":[{"name":"logs","mountPath":"/var/log/app"}]},
 {"op":"add","path":"/spec/template/spec/containers/-","value":{"name":"logs","image":"busybox:1.36","command":["sh","-c","tail -F /var/log/app/orders.log"],"volumeMounts":[{"name":"logs","mountPath":"/var/log/app"}]}}]'
kubectl -n d-orders rollout status deployment orders --timeout=120s
```

</details>
