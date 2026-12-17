source /questions/_shared/exam.sh
d=/course/sc104/publish/2
fresh_dir $d
learn_chart $d/hello
on "$CONTROLPLANE" "helm package $d/hello -d $d/repo"
