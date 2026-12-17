source /questions/_shared/exam.sh
fresh_ns cx-legacy
fresh_dir /course/config-32
node_sh <<'KUBEDRILL_SETUP'
kubectl -n cx-legacy create secret generic vendor --from-literal=license=QX7-LAB-2291 --from-literal=seat=4
KUBEDRILL_SETUP
