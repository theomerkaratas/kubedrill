source /questions/_shared/exam.sh
d=/course/sc104/hooks/2
fresh_dir $d
learn_chart $d/hello
for h in backup notify; do
put $d/hello/templates/$h.yaml <<YAML
apiVersion: batch/v1
kind: Job
metadata:
  name: {{ .Release.Name }}-$h
  annotations:
    helm.sh/hook: pre-upgrade
spec:
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: $h
          image: busybox:1.36
          command: [echo, $h]
YAML
done
