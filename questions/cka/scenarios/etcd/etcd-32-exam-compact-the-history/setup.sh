source /questions/_shared/exam.sh
fresh_dir /course/etcd-32
source /questions/_shared/etcd.sh
new_etcd_lab
for i in 1 2 3 4 5; do lab put /k $i; done
