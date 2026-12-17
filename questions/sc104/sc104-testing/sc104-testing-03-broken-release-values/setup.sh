source /questions/_shared/exam.sh
fresh_ns sc104-testing-3
d=/course/sc104/testing/3
fresh_dir $d
learn_chart $d/hello
helm install shop $d/hello -n sc104-testing-3 --set message=open --set image.tag=1.27-alpnie
