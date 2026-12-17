source /questions/_shared/exam.sh
fresh_ns mx-images
fresh_dir /course/monitoring-31
node_sh <<'KUBEDRILL_SETUP'
kubectl -n mx-images run banner --image=nginx:0.0.0-missing
for i in $(seq 30); do kubectl -n mx-images get events --field-selector involvedObject.name=banner,type=Warning -o name | grep -q . && break; sleep 3; done
KUBEDRILL_SETUP
