# Native sidecar for log shipping

Deployment `ledger` in Namespace `wx-ledger` writes its log to `/var/log/ledger/app.log` on an emptyDir volume named `logs`. Add a **native sidecar** (an init container that keeps running) named `shipper`, image `busybox:1.36`, which runs `tail -F /var/log/ledger/app.log` and mounts the same volume.

<details>
<summary>Hint</summary>

An init container with `restartPolicy: Always` is a sidecar.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wx-ledger patch deploy ledger -p '{"spec":{"template":{"spec":{"initContainers":[{"name":"shipper","image":"busybox:1.36","restartPolicy":"Always","command":["tail","-F","/var/log/ledger/app.log"],"volumeMounts":[{"name":"logs","mountPath":"/var/log/ledger"}]}]}}}}'
kubectl -n wx-ledger rollout status deploy ledger --timeout=120s
```

</details>
