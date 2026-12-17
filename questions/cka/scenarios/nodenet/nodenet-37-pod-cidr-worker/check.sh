source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/37/podcidr.txt)" = "$(kubectl get node cka-worker -o jsonpath="{.spec.podCIDR}")" ]'
