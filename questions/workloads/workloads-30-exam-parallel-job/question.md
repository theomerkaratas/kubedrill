# Parallel Job

Create Job `import` in Namespace `wx-etl` with image `busybox:1.36` and command `sh -c 'sleep 2'`. It must complete `6` times, with `3` Pods running in parallel, and retry at most `2` times. Wait until it has completed.

<details>
<summary>Hint</summary>

Generate the YAML with `kubectl create job --dry-run=client -o yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: batch/v1
kind: Job
metadata: {name: import, namespace: wx-etl}
spec:
  completions: 6
  parallelism: 3
  backoffLimit: 2
  template:
    spec:
      restartPolicy: Never
      containers:
        - {name: import, image: "busybox:1.36", command: [sh, -c, "sleep 2"]}
EOF
kubectl -n wx-etl wait --for=condition=Complete job/import --timeout=180s
```

</details>
