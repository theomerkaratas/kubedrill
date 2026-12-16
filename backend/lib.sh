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

# Write stdin to a file on the control plane:  put /course/1/values.yaml <<'EOF'
put() {
  docker exec -i "$CONTROLPLANE" sh -c 'mkdir -p "$(dirname "$1")" && cat > "$1"' put "$1"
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
