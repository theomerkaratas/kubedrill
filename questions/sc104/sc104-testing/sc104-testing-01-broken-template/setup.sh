source /questions/_shared/exam.sh
d=/course/sc104/testing/1
fresh_dir $d
learn_chart $d/hello
on "$CONTROLPLANE" "sed -i 's/replicas: .*/replicas: {{ .Values.replicas }/' $d/hello/templates/deployment.yaml"
