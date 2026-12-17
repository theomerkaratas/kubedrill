source /questions/_shared/constraint.sh
fresh_dir /course/hard/13
fresh_ns hard-reports
kubectl apply -f - <<'YAML'
apiVersion: batch/v1
kind: CronJob
metadata: {name: nightly, namespace: hard-reports}
spec:
  schedule: "0 3 * * *"
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: Never
          containers:
            - name: report
              image: busybox:1.36
              command: ["sh", "-c", "echo revenue=48213"]
YAML
freeze h13 cronjob/nightly hard-reports '{.metadata.uid} {.spec.schedule} {.spec.jobTemplate}'
