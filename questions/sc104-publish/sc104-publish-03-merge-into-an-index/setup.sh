source /questions/_shared/exam.sh
d=/course/sc104/publish/3
fresh_dir $d
learn_chart $d/hello
on "$CONTROLPLANE" "helm package $d/hello -d $d/old && helm repo index $d/old --url https://charts.example.test && mv $d/old/index.yaml $d/published-index.yaml && rm -r $d/old && helm package $d/hello --version 0.2.0 -d $d/new"
