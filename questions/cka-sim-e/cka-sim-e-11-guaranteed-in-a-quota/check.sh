source /questions/_shared/exam.sh
eq "All 3 replicas are ready" e-trading deploy/trading '{.status.readyReplicas}' 3
soon "The Pods are Guaranteed" '[ "$(kubectl -n e-trading get pods -l app=trading -o jsonpath="{range .items[*]}{.status.qosClass}{\"\\n\"}{end}" | sort -u)" = Guaranteed ]'
soon "All of the CPU quota is used" '[ "$(kubectl -n e-trading get quota trading -o jsonpath="{.status.used.requests\.cpu}")" = 600m ]'
soon "All of the memory quota is used" '[ "$(kubectl -n e-trading get quota trading -o jsonpath="{.status.used.requests\.memory}")" = 768Mi ]'
