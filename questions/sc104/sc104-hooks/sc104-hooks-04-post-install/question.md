# Run a smoke check after the install

Add a Job to the chart in `/course/sc104/hooks/4/hello`, in `templates/smoke.yaml`:

- name `<release name>-smoke`
- runs as a **post-install** hook
- one container, image `busybox:1.36`, command `echo installed`
- `restartPolicy: Never`

<details>
<summary>Hint</summary>

The annotation goes under `metadata.annotations`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/sc104/hooks/4/hello/templates/smoke.yaml <<'EOF'
apiVersion: batch/v1
kind: Job
metadata:
  name: {{ .Release.Name }}-smoke
  annotations:
    helm.sh/hook: post-install
spec:
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: smoke
          image: busybox:1.36
          command: [echo, installed]
EOF
```

</details>
