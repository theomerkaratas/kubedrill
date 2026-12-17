source /questions/_shared/exam.sh
fresh_ns hx-search
fresh_dir /course/helm-83
learn_chart /course/helm-83/chart
node_sh <<'KUBEDRILL_SETUP'
helm install indexer /course/helm-83/chart -n hx-search --set message=first
helm upgrade indexer /course/helm-83/chart -n hx-search --set message=stable
helm upgrade indexer /course/helm-83/chart -n hx-search --set message=broken --set image.tag=does-not-exist
KUBEDRILL_SETUP
