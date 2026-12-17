# A Job with limits

In Namespace `examtasks-37` create Job `batch-run` (image `busybox:1.36`, command `echo done`) which must complete `4` times, at most `2` Pods at once, and give up after `3` failures.

<details>
<summary>Hint</summary>

`kubectl create job --dry-run=client -o yaml`, then add the three fields under `spec`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: batch/v1
kind: Job
metadata: {name: batch-run, namespace: examtasks-37}
spec:
  completions: 4
  parallelism: 2
  backoffLimit: 3
  template:
    spec:
      restartPolicy: Never
      containers: [{name: run, image: "busybox:1.36", command: [echo, done]}]
YAML
kubectl -n examtasks-37 wait --for=condition=Complete job/batch-run --timeout=180s
```

</details>
