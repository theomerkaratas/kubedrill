source /questions/_shared/exam.sh
fresh_ns cx-grafana
fresh_dir /course/config-34
node_sh <<'KUBEDRILL_SETUP'
kubectl -n cx-grafana create configmap dashboards --from-literal=prod='{}' --from-literal=draft='{}'
KUBEDRILL_SETUP
