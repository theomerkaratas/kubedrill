# Run a Job before the install

Add a Job to the chart in `/course/sc104/hooks/1/hello`:

- Name: `<release name>-migrate`
- One container, image `busybox:1.36`, command `echo migrating`
- It must run as a `pre-install` hook

Then install the chart as release `web` in Namespace `sc104-hooks-1`.

<details>
<summary>Hint</summary>

A Job's Pod template needs `restartPolicy: Never` or `OnFailure`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/hooks/1/hello
cat > templates/migrate.yaml <<'EOF'
apiVersion: batch/v1
kind: Job
metadata:
  name: {{ .Release.Name }}-migrate
  annotations:
    helm.sh/hook: pre-install
spec:
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: migrate
          image: busybox:1.36
          command: [echo, migrating]
EOF
helm install web . -n sc104-hooks-1
```

</details>
