source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/32/ip.txt)" = "$(kubectl get node cka-worker -o jsonpath="{.status.addresses[?(@.type==\"InternalIP\")].address}")" ]'
