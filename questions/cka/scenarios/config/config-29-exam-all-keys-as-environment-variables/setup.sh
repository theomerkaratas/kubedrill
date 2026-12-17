source /questions/_shared/exam.sh
fresh_ns cx-pay
fresh_dir /course/config-29
node_sh <<'KUBEDRILL_SETUP'
kubectl -n cx-pay create secret generic gateway --from-literal=USER=svc-pay --from-literal=REGION=eu1
KUBEDRILL_SETUP
