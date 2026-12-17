source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
new_node kube-new
on kube-new 'kubeadm init --kubernetes-version "$(kubeadm version -o short)" --ignore-preflight-errors=all --pod-network-cidr=10.80.0.0/16 > /var/log/kubeadm-init.log 2>&1 || { tail -30 /var/log/kubeadm-init.log; exit 1; }'
on kube-new 'set -e
  m=/etc/kubernetes/manifests
  awk "/livenessProbe:/{p=1} p && /port:/{sub(/port: .*/, \"port: 6444\"); p=0} {print}" $m/kube-apiserver.yaml > /tmp/api && cat /tmp/api > $m/kube-apiserver.yaml
  awk "/livenessProbe:/{p=1} p && /port:/{sub(/port: .*/, \"port: 10267\"); p=0} {print}" $m/kube-controller-manager.yaml > /tmp/kcm && cat /tmp/kcm > $m/kube-controller-manager.yaml
  grep -q "port: 6444" $m/kube-apiserver.yaml
  grep -q "port: 10267" $m/kube-controller-manager.yaml'
