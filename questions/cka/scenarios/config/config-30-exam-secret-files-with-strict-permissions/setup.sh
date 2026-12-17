source /questions/_shared/exam.sh
fresh_ns cx-ssh
fresh_dir /course/config-30
node_sh <<'KUBEDRILL_SETUP'
kubectl -n cx-ssh create secret generic deploy-key --from-literal=id_lab=not-a-real-key
KUBEDRILL_SETUP
