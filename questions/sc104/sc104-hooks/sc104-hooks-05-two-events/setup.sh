source /questions/_shared/exam.sh
d=/course/sc104/hooks/5
fresh_dir $d
learn_chart $d/hello
put $d/hello/templates/migrate.yaml <<'YAML'
apiVersion: batch/v1
kind: Job
metadata:
  name: {{ .Release.Name }}-migrate
spec:
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: migrate
          image: busybox:1.36
          command: [echo, migrate]
YAML
