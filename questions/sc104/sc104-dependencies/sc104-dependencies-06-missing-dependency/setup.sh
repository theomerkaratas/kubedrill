source /questions/_shared/exam.sh
fresh_dir /course/sc104/dependencies/6
learn_chart /course/sc104/dependencies/6/hello
learn_chart /course/sc104/dependencies/6/cache
on "$CONTROLPLANE" "sed -i 's/^name: .*/name: cache/' /course/sc104/dependencies/6/cache/Chart.yaml; sed -i 's/-hello/-cache/g' /course/sc104/dependencies/6/cache/templates/*.yaml"
on "$CONTROLPLANE" "printf 'dependencies:\n  - name: cache\n    version: 0.1.0\n    repository: file://../cache\n' >> /course/sc104/dependencies/6/hello/Chart.yaml"
