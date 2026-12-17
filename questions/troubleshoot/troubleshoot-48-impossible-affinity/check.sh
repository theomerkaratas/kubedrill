source /questions/_shared/exam.sh
up "meter is ready" troubleshoot-48 deploy/meter
run "It runs on cka-worker" 'kubectl -n troubleshoot-48 get pods -l app=meter -o jsonpath="{.items[*].spec.nodeName}" | grep -q cka-worker'
