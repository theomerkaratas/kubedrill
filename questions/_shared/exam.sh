# Helpers for the exam-style scenarios. Source from setup.sh and check.sh.
source /questions/_shared/learn.sh

# node_sh <<'EOF' ... EOF: run a script on the control plane, with kubectl and helm ready.
node_sh() {
  docker exec -i "$CONTROLPLANE" sh -c 'cat > /tmp/kubedrill-setup.sh'
  docker exec -e KUBECONFIG=/etc/kubernetes/admin.conf -e HOME=/root "$CONTROLPLANE" \
    bash -eo pipefail /tmp/kubedrill-setup.sh </dev/null
}

# For check.sh
_node() { on "$CONTROLPLANE" "export KUBECONFIG=/etc/kubernetes/admin.conf; $1"; }
_retry() { local i; for i in 1 2 3 4 5 6; do _node "$1" && return 0; sleep 5; done; return 1; }
_match() { local out; out=$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null) && grep -Eq -- "$4" <<<"$out"; }
_absent() { local out; out=$(kubectl -n "$1" get "$2" --ignore-not-found -o name) && [ -z "$out" ]; }

# eq   "message" namespace resource jsonpath value   the field equals value
# like "message" namespace resource jsonpath regex   the field matches regex
# gone "message" namespace resource                  the resource does not exist
# run  "message" 'script'                            the script succeeds on the control plane
# soon "message" 'script'                            as run, retried for about 30s
# up   "message" namespace kind/name                 the rollout is complete
# A failed eq or like adds a "WHY:" line with what the cluster has now (never what is expected).
_found() {  # namespace resource jsonpath
  local got
  got=$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null) || { echo "WHY: $2 was not found in $1"; return; }
  if [ -z "$got" ]; then echo "WHY: that field is empty or not set"; else echo "WHY: it is now \"${got:0:120}\""; fi
}
eq() { local m=$1; shift; if is "$@" </dev/null >/dev/null 2>&1; then pass "$m"; else fail "$m"; _found "$1" "$2" "$3"; fi; }
like() { local m=$1; shift; if _match "$@" </dev/null >/dev/null 2>&1; then pass "$m"; else fail "$m"; _found "$1" "$2" "$3"; fi; }
gone() { if _absent "$2" "$3" </dev/null >/dev/null 2>&1; then pass "$1"; else fail "$1"; echo "WHY: $3 still exists in $2"; fi; }
run() { check "$1" _node "$2"; }
soon() { check "$1" _retry "$2"; }
up() { check "$1" kubectl -n "$2" rollout status "$3" --timeout=60s; }
