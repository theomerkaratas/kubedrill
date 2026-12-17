source /questions/_shared/exam.sh
fresh_ns jx-cap
fresh_dir /course/admission-24
node_sh <<'KUBEDRILL_SETUP'
kubectl delete validatingadmissionpolicybinding jx-replica-cap --ignore-not-found
kubectl delete validatingadmissionpolicy jx-replica-cap --ignore-not-found
KUBEDRILL_SETUP
