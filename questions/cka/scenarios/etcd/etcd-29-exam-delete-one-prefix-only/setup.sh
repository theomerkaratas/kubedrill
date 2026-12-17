source /questions/_shared/exam.sh
fresh_dir /course/etcd-29
source /questions/_shared/etcd.sh
new_etcd_lab
lab put /loadtest/1 x
lab put /loadtest/2 x
lab put /loadtest-config keep
lab put /prod/db primary
