# A Job that knows its number

Create Job `shards` in `workloads-38` (image `busybox:1.36`, command `echo shard`) with `3` completions in `Indexed` mode, so that every Pod gets its own index.

<details>
<summary>Hint</summary>

`spec.completionMode`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: batch/v1
kind: Job
metadata: {name: shards, namespace: workloads-38}
spec:
  completions: 3
  parallelism: 3
  completionMode: Indexed
  template:
    spec:
      restartPolicy: Never
      containers: [{name: c, image: "busybox:1.36", command: [echo, shard]}]
YAML
kubectl -n workloads-38 wait --for=condition=Complete job/shards --timeout=180s
```

</details>
