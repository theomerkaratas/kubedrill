source /questions/_shared/exam.sh
fresh_ns sc104-hooks-6
fresh_dir /course/sc104/hooks/6
learn_chart /course/sc104/hooks/6/hello
helm install web /course/sc104/hooks/6/hello -n sc104-hooks-6
