source /questions/_shared/troubleshoot.sh
broken_cluster
remote 'sed -i "s|- kube-scheduler$|- kube-schedulr|" /etc/kubernetes/manifests/kube-scheduler.yaml
  for i in $(seq 60); do [ -z "$(crictl ps -q --name "^kube-scheduler$")" ] && break; sleep 2; done
  kubectl create deployment web --image=nginx:1.25-alpine'
