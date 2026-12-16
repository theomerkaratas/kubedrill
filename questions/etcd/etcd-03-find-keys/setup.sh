source /questions/_shared/etcd.sh
install_etcd_tools
cp_run 'rm -rf /course/etcd3 && mkdir -p /course/etcd3'
kubectl delete namespace etcd-explore --ignore-not-found --timeout=120s
kubectl create namespace etcd-explore
for s in db-pass api-token smtp-login tls-backup; do
  kubectl -n etcd-explore create secret generic "$s" --from-literal=value="$s"
done
