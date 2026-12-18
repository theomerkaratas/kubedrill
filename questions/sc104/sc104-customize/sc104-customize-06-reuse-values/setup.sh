source /questions/_shared/exam.sh
fresh_ns sc104-customize-6
fresh_dir /course/sc104/customize/6
learn_chart /course/sc104/customize/6/hello
helm install web /course/sc104/customize/6/hello -n sc104-customize-6 --set message=blue
