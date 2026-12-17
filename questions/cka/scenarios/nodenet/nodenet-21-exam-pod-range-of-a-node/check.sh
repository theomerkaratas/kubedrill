source /questions/_shared/exam.sh
run "The CIDR is correct" '[ "$(tr -d "[:space:]" < /course/nodenet-21/cidr)" = "$(kubectl get node cka-worker -o jsonpath={.spec.podCIDR})" ]'
