source /questions/_shared/exam.sh
lab() { local i; for i in 1 2 3 4 5 6 7 8; do on kube-new "export KUBECONFIG=/etc/kubernetes/admin.conf; $1" && return 0; sleep 6; done; return 1; }

check "The scheduler manifest is repaired" on kube-new '! grep -q scheduIer /etc/kubernetes/manifests/kube-scheduler.yaml'
check "ferry-worker is Running" lab '[ "$(kubectl get pod ferry-worker -o jsonpath="{.status.phase}")" = Running ]'
