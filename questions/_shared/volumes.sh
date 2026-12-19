# Helpers for the Volumes questions. Source from setup.sh and check.sh.

# fresh_ns NAME: recreate an empty Namespace, and remove the PersistentVolumes its claims left behind
fresh_ns() {
  local pv
  kubectl delete namespace "$1" --ignore-not-found --timeout=180s
  for pv in $(kubectl get pv -o jsonpath="{range .items[?(@.spec.claimRef.namespace=='$1')]}{.metadata.name}{'\n'}{end}"); do
    kubectl delete pv "$pv" --ignore-not-found --timeout=60s
  done
  kubectl create namespace "$1" || return
  if declare -F kd_own >/dev/null; then kd_own namespace "$1"; fi
}

# host_pv NAME CLASS SIZE: a PersistentVolume backed by /opt/cka-lab/NAME on the worker
host_pv() {
  on "$WORKER" "rm -rf /opt/cka-lab/$1 && mkdir -p /opt/cka-lab/$1"
  kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolume
metadata:
  name: $1
spec:
  capacity:
    storage: $3
  accessModes: [ReadWriteOnce]
  persistentVolumeReclaimPolicy: Retain
  storageClassName: $2
  hostPath:
    path: /opt/cka-lab/$1
  nodeAffinity:
    required:
      nodeSelectorTerms:
        - matchExpressions:
            - key: kubernetes.io/hostname
              operator: In
              values: [$WORKER]
EOF
  if declare -F kd_own >/dev/null; then kd_own pv "$1"; fi
}

# For check.sh
is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
ready() { kubectl -n "$1" wait --for=condition=Ready "pod/$2" --timeout=60s; }
rolled_out() { kubectl -n "$1" rollout status "$2" --timeout=60s; }
bound() { kubectl -n "$1" wait --for=jsonpath='{.status.phase}'=Bound "pvc/$2" --timeout=20s; }
