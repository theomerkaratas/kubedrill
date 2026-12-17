source /questions/_shared/exam.sh
fresh_dir /course/etcd-28
source /questions/_shared/etcd.sh
new_etcd_lab
for i in 1 2 3 4 5 6 7; do lab put /sessions/u$i x; done
lab put /sessionsold x
