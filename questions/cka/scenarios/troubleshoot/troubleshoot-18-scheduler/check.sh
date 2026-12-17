source /questions/_shared/troubleshoot.sh
check "kube-scheduler is running" remote 'kubectl -n kube-system wait --for=condition=Ready pod/kube-scheduler-kube-new --timeout=30s && test -n "$(crictl ps -q --name "^kube-scheduler$")"'
check "Deployment web is running" remote 'kubectl rollout status deployment/web --timeout=45s'
