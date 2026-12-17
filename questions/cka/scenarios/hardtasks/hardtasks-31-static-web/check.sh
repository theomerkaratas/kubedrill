source /questions/_shared/exam.sh
run "The manifest is in the static Pod directory" 'grep -rl "hardtasks-31-static" /etc/kubernetes/manifests/'
soon "The mirror Pod exists with the probe" '[ "$(kubectl get pod hardtasks-31-static-cka-control-plane -o jsonpath="{.spec.containers[0].readinessProbe.httpGet.port}")" = 80 ]'
