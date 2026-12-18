source /questions/_shared/constraint.sh
fresh_ns harder-06
kubectl -n harder-06 create serviceaccount reporter
kubectl apply -f - <<'YAML'
apiVersion: batch/v1
kind: CronJob
metadata: {name: report, namespace: harder-06}
spec:
  schedule: "0 0 31 2 *"
  suspend: true
  concurrencyPolicy: Allow
  successfulJobsHistoryLimit: 10
  failedJobsHistoryLimit: 10
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: Never
          containers:
            - {name: report, image: "busybox:1.36", command: [sh, -c, "echo report done"]}
YAML
freeze h06 cronjob/report harder-06 '{.metadata.uid}'
