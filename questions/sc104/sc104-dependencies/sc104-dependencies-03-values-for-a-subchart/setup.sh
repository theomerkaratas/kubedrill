source /questions/_shared/exam.sh
d=/course/sc104/dependencies/3
fresh_dir $d
learn_chart $d/hello
learn_chart $d/cache
on "$CONTROLPLANE" "sed -i 's/^name: .*/name: cache/' $d/cache/Chart.yaml; sed -i 's/-hello/-cache/g' $d/cache/templates/*.yaml"
on "$CONTROLPLANE" "printf 'dependencies:\n  - name: cache\n    version: 0.1.0\n    repository: file://../cache\n' >> $d/hello/Chart.yaml && helm dependency update $d/hello"
