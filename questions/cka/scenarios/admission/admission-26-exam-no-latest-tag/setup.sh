source /questions/_shared/exam.sh
fresh_ns jx-tags
fresh_dir /course/admission-26
node_sh <<'KUBEDRILL_SETUP'
kubectl delete validatingadmissionpolicybinding jx-no-latest --ignore-not-found
kubectl delete validatingadmissionpolicy jx-no-latest --ignore-not-found
KUBEDRILL_SETUP
