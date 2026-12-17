source /questions/_shared/exam.sh
soon "Pod web-resolver is running" '[ "$(kubectl -n g-dns get pod web-resolver -o jsonpath="{.status.phase}")" = Running ]'
eq "The Service listens on port 80" g-dns svc/web-resolver-svc '{.spec.ports[0].port}' 80
run "web.svc shows the ClusterIP" 'ip=$(kubectl -n g-dns get svc web-resolver-svc -o jsonpath="{.spec.clusterIP}") && [ -n "$ip" ] && grep -qF "$ip" /course/sim-g/6/web.svc'
run "web.pod shows the Pod IP" 'ip=$(kubectl -n g-dns get pod web-resolver -o jsonpath="{.status.podIP}") && [ -n "$ip" ] && grep -qF "$ip" /course/sim-g/6/web.pod'
