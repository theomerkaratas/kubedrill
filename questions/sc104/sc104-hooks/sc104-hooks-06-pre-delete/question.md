# Run a job before a release is deleted

Release `web` of the chart in `/course/sc104/hooks/6/hello` is installed in Namespace `sc104-hooks-6`.

1. Add a template `templates/goodbye-job.yaml` with a Job `{{ .Release.Name }}-goodbye` (image `busybox:1.36`, command `echo goodbye`, `restartPolicy: Never`) that is a `pre-delete` hook.
2. Make the release know the hook.
3. Uninstall the release.

When you are done the release is gone, but the Job that ran at deletion has to be left in the Namespace, finished.

<details>
<summary>Hint</summary>

The annotation is `"helm.sh/hook": pre-delete`. Without a `helm.sh/hook-delete-policy` the finished Job stays.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/sc104/hooks/6/hello/templates/goodbye-job.yaml <<'YAML'
apiVersion: batch/v1
kind: Job
metadata:
  name: {{ .Release.Name }}-goodbye
  annotations:
    "helm.sh/hook": pre-delete
spec:
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: goodbye
          image: busybox:1.36
          command: ["echo", "goodbye"]
YAML
helm upgrade web /course/sc104/hooks/6/hello -n sc104-hooks-6
helm uninstall web -n sc104-hooks-6
kubectl -n sc104-hooks-6 get jobs
```

</details>
