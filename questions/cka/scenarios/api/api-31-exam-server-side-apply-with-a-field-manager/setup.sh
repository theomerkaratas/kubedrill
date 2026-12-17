source /questions/_shared/exam.sh
fresh_ns px-own
fresh_dir /course/api-31
node_sh <<'KUBEDRILL_SETUP'
printf 'apiVersion: v1\nkind: ConfigMap\nmetadata:\n  name: rollout\n  namespace: px-own\ndata:\n  wave: "2"\n' > /course/api-31/cm.yaml
KUBEDRILL_SETUP
