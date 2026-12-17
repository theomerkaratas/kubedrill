# The HPA scenarios install their own metrics-server. This one starts without any.
source /questions/_shared/metrics.sh
remove_metrics_server
helm uninstall metrics-server -n kube-system --wait 2>/dev/null || true
helm repo add metrics-server https://kubernetes-sigs.github.io/metrics-server/ --force-update
helm repo update metrics-server
