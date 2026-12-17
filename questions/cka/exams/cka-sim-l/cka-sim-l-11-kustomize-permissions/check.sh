source /questions/_shared/exam.sh
as='--as=system:serviceaccount:l-dash:dashboard-sa'
run "It can list Pods" "kubectl auth can-i list pods -n l-dash $as"
run "It can watch Pods" "kubectl auth can-i watch pods -n l-dash $as"
run "The overlay renders the permission" 'kubectl kustomize /course/sim-l/11/dashboard/overlays/dev | grep -q pods'
up "The application is ready" l-dash deploy/dashboard
