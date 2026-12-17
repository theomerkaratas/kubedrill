source /questions/_shared/constraint.sh
fresh_dir /course/hard/7
on "$CONTROLPLANE" 'rm -f /etc/kubernetes/manifests/edge-status.yaml'
fresh_ns hard-edge
