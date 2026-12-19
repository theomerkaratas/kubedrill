# Helpers available in every question's setup.sh and check.sh.

CONTROLPLANE=cka-control-plane
# LAB_NODES=1 is the single-node lab: there is no worker, and WORKER is empty. The scenarios which
# need it are marked "needs": ["worker"] in index.json (backend/tools/needs_worker.py) and don't run.
if [ "${LAB_NODES:-2}" = 1 ]; then WORKER=""; else WORKER=cka-worker; fi

# kubectl against the lab cluster. stdin is forwarded, so heredocs work:
#   kubectl apply -f - <<EOF ... EOF
kubectl() {
  docker exec -i -e KUBECONFIG=/etc/kubernetes/admin.conf "$CONTROLPLANE" kubectl "$@"
}

# helm against the lab cluster (runs on the control plane node).
helm() {
  docker exec -i -e KUBECONFIG=/etc/kubernetes/admin.conf "$CONTROLPLANE" helm "$@"
}

# Write stdin to a file on the control plane:  put /course/1/values.yaml <<'EOF'
put() {
  docker exec -i "$CONTROLPLANE" sh -c 'mkdir -p "$(dirname "$1")" && cat > "$1"' put "$1"
}

# Run a shell command on a node:  on "$WORKER" 'systemctl stop kubelet'
on() {
  local node=$1
  shift
  if [ -z "$node" ]; then
    echo "on: no such node (this lab has no worker, LAB_NODES=1)" >&2
    return 1
  fi
  docker exec "$node" bash -c "$*" </dev/null
}

# For check.sh
pass() { echo "PASS: $*"; }
fail() { echo "FAIL: $*"; }

# check "description" command...   -> PASS if the command succeeds
check() {
  local msg=$1
  shift
  if "$@" </dev/null >/dev/null 2>&1; then pass "$msg"; else fail "$msg"; fi
}

# Run before every setup.sh, so that one scenario's changes to the nodes don't break
# the next one. Scenarios which taint or label nodes use keys starting with kubedrill.io/
reset_nodes() {
  local node key available
  # An exam task breaks the controller-manager on purpose. Put it back first:
  # without it no Namespace can be deleted and no later setup finishes.
  on "$CONTROLPLANE" 'f=/var/lib/kubedrill/heal/kube-controller-manager.yaml
    if [ -f $f ]; then cat $f > /etc/kubernetes/manifests/kube-controller-manager.yaml && rm $f; fi' 2>/dev/null || true
  # Another one makes its own StorageClass the default, which would capture every later claim.
  kubectl annotate storageclass kubedrill-local storageclass.kubernetes.io/is-default-class- >/dev/null 2>&1 || true
  # While a registered API doesn't answer (metrics-server is down), no Namespace can be
  # deleted, and every setup starts by deleting one. The scenarios which need
  # metrics-server install it again.
  available=$(kubectl get apiservice v1beta1.metrics.k8s.io -o jsonpath='{.status.conditions[?(@.type=="Available")].status}' 2>/dev/null) || available=none
  case $available in
    True | none) ;;
    *) kubectl delete apiservice v1beta1.metrics.k8s.io --ignore-not-found || true ;;
  esac
  for node in "$CONTROLPLANE" ${WORKER:+"$WORKER"}; do
    kubectl uncordon "$node" >/dev/null 2>&1 || true
    for key in $(kubectl get node "$node" -o jsonpath='{range .spec.taints[*]}{.key}{"\n"}{end}' 2>/dev/null | grep '^kubedrill.io/' || true); do
      kubectl taint node "$node" "$key-" >/dev/null 2>&1 || true
    done
    for key in $(kubectl get node "$node" -o go-template='{{range $k, $v := .metadata.labels}}{{$k}}{{"\n"}}{{end}}' 2>/dev/null | grep '^kubedrill.io/' || true); do
      kubectl label node "$node" "$key-" >/dev/null 2>&1 || true
    done
  done
}
