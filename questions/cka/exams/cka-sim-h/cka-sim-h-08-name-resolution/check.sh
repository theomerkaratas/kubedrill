source /questions/_shared/exam.sh
soon "Pod lookup-target is running" '[ "$(kubectl -n h-lookup get pod lookup-target -o jsonpath="{.status.phase}")" = Running ]'
eq "The Service listens on port 80" h-lookup svc/lookup-target-svc '{.spec.ports[0].port}' 80
run "service.txt shows the ClusterIP" 'ip=$(kubectl -n h-lookup get svc lookup-target-svc -o jsonpath="{.spec.clusterIP}") && [ -n "$ip" ] && grep -qF "$ip" /course/sim-h/8/service.txt'
run "pod.txt shows the Pod IP" 'ip=$(kubectl -n h-lookup get pod lookup-target -o jsonpath="{.status.podIP}") && [ -n "$ip" ] && grep -qF "$ip" /course/sim-h/8/pod.txt'
