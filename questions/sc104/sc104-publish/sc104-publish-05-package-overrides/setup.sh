source /questions/_shared/exam.sh
d=/course/sc104/publish/5
fresh_dir $d
learn_chart $d/hello
on "$CONTROLPLANE" "mkdir -p $d/dist"
