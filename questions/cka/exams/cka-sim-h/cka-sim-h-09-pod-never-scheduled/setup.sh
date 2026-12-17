source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
build_lab() {
new_node kube-new
on kube-new 'kubeadm init --kubernetes-version "$(kubeadm version -o short)" --ignore-preflight-errors=all --pod-network-cidr=10.78.0.0/16 > /var/log/kubeadm-init.log 2>&1 || { tail -30 /var/log/kubeadm-init.log; exit 1; }'
on kube-new 'set -e
export KUBECONFIG=/etc/kubernetes/admin.conf
img=$(kubeadm config images list 2>/dev/null | grep pause)
for i in $(seq 60); do kubectl get serviceaccount default >/dev/null 2>&1 && break; sleep 2; done
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: ledger-api}
spec:
  replicas: 1
  selector: {matchLabels: {app: ledger-api}}
  template:
    metadata: {labels: {app: ledger-api}}
    spec:
      hostNetwork: true
      tolerations: [{operator: Exists}]
      containers: [{name: api, image: "$img"}]
YAML
for i in $(seq 60); do [ "$(kubectl get deploy ledger-api -o jsonpath="{.status.replicas}")" = 1 ] && break; sleep 2; done
m=/etc/kubernetes/manifests
sed -E "s|^( *- )kube-controller-manager$|\1kube-contro1ler-manager|" $m/kube-controller-manager.yaml > /tmp/kcm && cat /tmp/kcm > $m/kube-controller-manager.yaml
sed "s|kubeconfig=/etc/kubernetes/scheduler.conf|kubeconfig=/etc/kubernetes/scheduIer.conf|g" $m/kube-scheduler.yaml > /tmp/sch && cat /tmp/sch > $m/kube-scheduler.yaml
# Carry on as soon as both broken components have stopped running.
for i in $(seq 60); do
  pgrep -x kube-controller >/dev/null || pgrep -x kube-scheduler >/dev/null || break
  sleep 1
done
kubectl scale deployment ledger-api --replicas=2
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: ferry-worker}
spec:
  hostNetwork: true
  tolerations: [{operator: Exists}]
  containers: [{name: worker, image: "$img"}]
YAML
'
}

# Task 3 normally built this cluster already.
on kube-new 'kubectl --kubeconfig /etc/kubernetes/admin.conf get pod ferry-worker' >/dev/null 2>&1 || build_lab
