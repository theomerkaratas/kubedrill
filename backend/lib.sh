# Helpers available in every question's setup.sh and check.sh.

CONTROLPLANE=cka-control-plane
WORKER=cka-worker

# kubectl against the lab cluster. stdin is forwarded, so heredocs work:
#   kubectl apply -f - <<EOF ... EOF
kubectl() {
  docker exec -i -e KUBECONFIG=/etc/kubernetes/admin.conf "$CONTROLPLANE" kubectl "$@"
}

# helm against the lab cluster (runs on the control plane node).
helm() {
  docker exec -i -e KUBECONFIG=/etc/kubernetes/admin.conf "$CONTROLPLANE" helm "$@"
}

# What a scenario's setup created, so that it can be removed again without deleting the cluster.
# While a setup runs, KUBEDRILL_SCENARIO is its id. Objects get the label kubedrill.io/scenario=<id>
# (kd_own), and what has no labels, like files on the control plane, is listed in
# $KD_FOOTPRINT/<id> on the control plane, one "<kind> <name>" per line. Both do nothing outside a
# setup and never fail: a scenario must run exactly as it did without them.
KD_FOOTPRINT=${KD_FOOTPRINT:-/var/lib/kubedrill/footprint}

# kd_record "dir /course/1": remember a line for the running scenario, once.
kd_record() {
  [ -n "${KUBEDRILL_SCENARIO:-}" ] || return 0
  docker exec "$CONTROLPLANE" sh -c 'mkdir -p "$1" && touch "$1/$2" && { grep -qxF -- "$3" "$1/$2" || echo "$3" >> "$1/$2"; }' \
    kd "$KD_FOOTPRINT" "$KUBEDRILL_SCENARIO" "$1" </dev/null >/dev/null 2>&1 || true
}

# kd_own namespace NAME: the running scenario created it. Works for any kind, which is what to call for
# PersistentVolumes, ClusterRoles, StorageClasses and so on: they are in no namespace, so removing the
# scenario's namespaces would leave them behind. An id too long for a label value is only recorded.
kd_own() {
  [ -n "${KUBEDRILL_SCENARIO:-}" ] || return 0
  kubectl label "$1" "$2" "kubedrill.io/scenario=$KUBEDRILL_SCENARIO" --overwrite </dev/null >/dev/null 2>&1 || true
  kd_record "$1 $2"
}

# Write stdin to a file on the control plane:  put /course/1/values.yaml <<'EOF'
put() {
  docker exec -i "$CONTROLPLANE" sh -c 'mkdir -p "$(dirname "$1")" && cat > "$1"' put "$1" || return
  kd_record "file $1"
}

# Run a shell command on a node:  on "$WORKER" 'systemctl stop kubelet'
on() {
  local node=$1
  shift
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
  for node in "$CONTROLPLANE" "$WORKER"; do
    kubectl uncordon "$node" >/dev/null 2>&1 || true
    for key in $(kubectl get node "$node" -o jsonpath='{range .spec.taints[*]}{.key}{"\n"}{end}' 2>/dev/null | grep '^kubedrill.io/' || true); do
      kubectl taint node "$node" "$key-" >/dev/null 2>&1 || true
    done
    for key in $(kubectl get node "$node" -o go-template='{{range $k, $v := .metadata.labels}}{{$k}}{{"\n"}}{{end}}' 2>/dev/null | grep '^kubedrill.io/' || true); do
      kubectl label node "$node" "$key-" >/dev/null 2>&1 || true
    done
  done
}
