# Helpers for the Troubleshooting questions. Source from setup.sh and check.sh.

fresh_ns() {
  kubectl delete namespace "$1" --ignore-not-found --timeout=180s
  kubectl create namespace "$1"
  if declare -F kd_own >/dev/null; then kd_own namespace "$1"; fi
  wait_serviceaccount "$1"
}

# deploy NAMESPACE NAME: a Deployment from stdin, which holds the lines of the container spec
# (indented by 10 spaces). Pods have to stay up for 10s to count as available.
deploy() {
  { cat <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: $2
  namespace: $1
spec:
  replicas: ${REPLICAS:-1}
  minReadySeconds: 10
  selector:
    matchLabels:
      app: $2
  template:
    metadata:
      labels:
        app: $2
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: app
EOF
    cat
  } | kubectl apply -f -
}

# broken_cluster: a fresh single-node cluster on the machine kube-new, for questions
# which break the kubelet or the control plane. The lab's own cluster is not affected.
broken_cluster() {
  source /questions/_shared/nodes.sh
  new_node kube-new
  echo "Initializing a cluster on kube-new"
  on kube-new 'set -e
    mkdir -p /etc/cni/net.d
    cat > /etc/cni/net.d/10-lab.conflist <<JSON
{"cniVersion":"0.4.0","name":"lab","plugins":[{"type":"ptp","ipMasq":true,"ipam":{"type":"host-local","ranges":[[{"subnet":"10.210.0.0/24"}]],"routes":[{"dst":"0.0.0.0/0"}]}}]}
JSON
    kubeadm init --kubernetes-version "$(kubeadm version -o short)" --pod-network-cidr 10.210.0.0/16 --ignore-preflight-errors=all >/var/log/kubeadm-init.log 2>&1 || { tail -30 /var/log/kubeadm-init.log; exit 1; }
    mkdir -p /root/.kube && cp /etc/kubernetes/admin.conf /root/.kube/config
    export KUBECONFIG=/root/.kube/config
    kubectl taint nodes --all node-role.kubernetes.io/control-plane- >/dev/null
    kubectl wait --for=condition=Ready node/kube-new --timeout=180s
    for i in $(seq 30); do kubectl get serviceaccount default >/dev/null 2>&1 && exit 0; sleep 2; done
    exit 1'
}

remote() { on kube-new "export KUBECONFIG=/etc/kubernetes/admin.conf; $*"; }

# For check.sh
is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
rolled_out() { kubectl -n "$1" rollout status "deployment/$2" --timeout=45s; }
reaches() { local i; for i in 1 2 3; do kubectl -n "$1" exec client -- wget -q -O /dev/null -T 3 "$2" && return 0; sleep 2; done; return 1; }

# Pods can't be created until the Namespace has its default ServiceAccount
wait_serviceaccount() {
  local i
  for i in $(seq 30); do
    kubectl -n "$1" get serviceaccount default >/dev/null 2>&1 && return 0
    sleep 1
  done
  return 1
}
