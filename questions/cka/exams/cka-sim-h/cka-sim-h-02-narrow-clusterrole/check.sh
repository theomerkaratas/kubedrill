source /questions/_shared/exam.sh
as='--as=system:serviceaccount:h-inventory:inventory-bot'
run "It can get Namespaces" "kubectl auth can-i get namespaces $as"
run "It cannot delete Namespaces" "! kubectl auth can-i delete namespaces $as"
run "It cannot list Namespaces" "! kubectl auth can-i list namespaces $as"
run "It cannot get Pods" "! kubectl auth can-i get pods -n default $as"
