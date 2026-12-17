source /questions/_shared/exam.sh
fresh_ns hardtasks-31
on "$CONTROLPLANE" "rm -f /etc/kubernetes/manifests/hardtasks-31-static.yaml"
for i in $(seq 40); do kubectl get pod hardtasks-31-static-cka-control-plane >/dev/null 2>&1 || break; sleep 2; done
