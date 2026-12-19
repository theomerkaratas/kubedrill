# Helpers for the Network Policy questions. Source from setup.sh and check.sh.

# fresh_ns NAME [key=value]: recreate an empty Namespace
fresh_ns() {
  kubectl delete namespace "$1" --ignore-not-found --timeout=120s
  kubectl create namespace "$1"
  if declare -F kd_own >/dev/null; then kd_own namespace "$1"; fi
  wait_serviceaccount "$1"
  if [ -n "${2:-}" ]; then kubectl label namespace "$1" "$2"; fi
}

# pod NAMESPACE NAME "key: value" PORT...: a Pod serving HTTP on every PORT, which also has wget
pod() {
  local ns=$1 name=$2 label=$3 port
  shift 3
  {
    cat <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: $name
  namespace: $ns
  labels:
    $label
spec:
  terminationGracePeriodSeconds: 0
  containers:
EOF
    for port in "$@"; do
      cat <<EOF
    - name: http-$port
      image: busybox:1.36
      command: ["sh", "-c", "mkdir /www && echo '$name:$port' > /www/index.html && exec httpd -f -p $port -h /www"]
      readinessProbe:
        tcpSocket:
          port: $port
        periodSeconds: 2
EOF
    done
  } | kubectl apply -f -
}

wait_pods() {
  local ns
  for ns in "$@"; do
    kubectl -n "$ns" wait --for=condition=Ready pod --all --timeout=180s
  done
}

# default_deny NAMESPACE: deny all ingress to every Pod in it
default_deny() {
  kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny-ingress
  namespace: $1
spec:
  podSelector: {}
  policyTypes: [Ingress]
EOF
}

# For check.sh. Endpoints are written as namespace/pod.
pod_ip() { kubectl -n "${1%/*}" get pod "${1#*/}" -o jsonpath='{.status.podIP}'; }
connects() { kubectl -n "${1%/*}" exec "${1#*/}" -- wget -q -O /dev/null -T 2 "http://$2:$3/"; }

# allowed FROM TO PORT: the connection works (retried while policies propagate)
allowed() {
  local ip i
  ip=$(pod_ip "$2") && [ -n "$ip" ] || return 1
  for i in 1 2 3; do
    connects "$1" "$ip" "$3" && return 0
    sleep 1
  done
  return 1
}

# blocked FROM TO PORT: both Pods are fine, but the connection does not get through
blocked() {
  local ip i
  ip=$(pod_ip "$2") && [ -n "$ip" ] || return 1
  kubectl -n "${1%/*}" exec "${1#*/}" -- true || return 1
  kubectl -n "${2%/*}" wait --for=condition=Ready "pod/${2#*/}" --timeout=5s || return 1
  for i in 1 2 3; do
    connects "$1" "$ip" "$3" || return 0
    sleep 1
  done
  return 1
}

exists() { kubectl -n "$1" get networkpolicy "$2"; }

# Pods can't be created until the Namespace has its default ServiceAccount
wait_serviceaccount() {
  local i
  for i in $(seq 30); do
    kubectl -n "$1" get serviceaccount default >/dev/null 2>&1 && return 0
    sleep 1
  done
  return 1
}
