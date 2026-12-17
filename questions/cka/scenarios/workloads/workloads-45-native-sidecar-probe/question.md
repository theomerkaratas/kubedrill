# A sidecar that outlives nothing

Create Job `export` in `workloads-45`: the main container `main` (`busybox:1.36`) runs `echo exported`, and a **native sidecar** `proxy` (`busybox:1.36`, `sleep infinity`) runs next to it. The Job must still complete.

<details>
<summary>Hint</summary>

A sidecar is an init container with `restartPolicy: Always`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: batch/v1
kind: Job
metadata: {name: export, namespace: workloads-45}
spec:
  template:
    spec:
      restartPolicy: Never
      terminationGracePeriodSeconds: 1
      initContainers:
        - {name: proxy, image: "busybox:1.36", restartPolicy: Always, command: [sleep, infinity]}
      containers: [{name: main, image: "busybox:1.36", command: [echo, exported]}]
YAML
kubectl -n workloads-45 wait --for=condition=Complete job/export --timeout=180s
```

</details>
