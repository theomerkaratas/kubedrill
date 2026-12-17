source /questions/_shared/exam.sh
check "crystal-web is deployed" deployed l-crystal crystal-web
run "Chart version is 1.3.4" 'helm list -n l-crystal -o json | grep -q "\"chart\":\"crystal-1.3.4\""'
soon "3 Pods are ready" '[ "$(kubectl -n l-crystal get deploy crystal-web -o jsonpath="{.status.readyReplicas}")" = 3 ]'
