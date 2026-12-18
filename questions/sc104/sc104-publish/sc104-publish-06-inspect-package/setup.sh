source /questions/_shared/exam.sh
fresh_dir /course/sc104/publish/6
learn_chart /course/sc104/publish/6/hello
on "$CONTROLPLANE" "sed -i 's/^replicas: .*/replicas: 4/' /course/sc104/publish/6/hello/values.yaml"
helm package /course/sc104/publish/6/hello -d /course/sc104/publish/6/out --version 2.3.1
