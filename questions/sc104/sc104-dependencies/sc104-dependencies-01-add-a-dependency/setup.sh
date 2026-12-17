source /questions/_shared/exam.sh
d=/course/sc104/dependencies/1
fresh_dir $d
learn_chart $d/hello
learn_chart $d/cache
on "$CONTROLPLANE" "sed -i 's/^name: .*/name: cache/' $d/cache/Chart.yaml; sed -i 's/-hello/-cache/g' $d/cache/templates/*.yaml"
