# A Job that removes itself

Create Job `once` in `workloads-39` (image `busybox:1.36`, command `echo once`) which Kubernetes deletes by itself `600` seconds after it has finished.

<details>
<summary>Hint</summary>

`spec.ttlSecondsAfterFinished`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: batch/v1
kind: Job
metadata: {name: once, namespace: workloads-39}
spec:
  ttlSecondsAfterFinished: 600
  template:
    spec:
      restartPolicy: Never
      containers: [{name: c, image: "busybox:1.36", command: [echo, once]}]
YAML
```

</details>
