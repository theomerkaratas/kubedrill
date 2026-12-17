source /questions/_shared/etcd.sh
new_etcd_lab
lab put /payments/provider stripe
cp_run 'rm -rf /course/etcd10 && mkdir -p /course/etcd10
  cp /etc/kubernetes/pki/etcd/ca.crt /etc/kubernetes/pki/etcd/server.crt /etc/kubernetes/pki/etcd/server.key /course/etcd10/'
