source /questions/_shared/learn.sh
check "Both replicas are ready" is sc09 deployment/web '{.status.readyReplicas}' 2
apart() { [ "$(kubectl -n sc09 get pods -l app=web -o jsonpath='{range .items[*]}{.spec.nodeName}{"\n"}{end}' | sort -u | wc -l)" -eq 2 ]; }
check "They run on two different nodes" apart
