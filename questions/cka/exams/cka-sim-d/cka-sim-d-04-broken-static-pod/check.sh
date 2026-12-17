source /questions/_shared/exam.sh
run "The manifest uses busybox:1.36" 'grep -Eq "image: *\"?busybox:1.36\"? *$" /etc/kubernetes/manifests/audit-agent.yaml'
soon "The static Pod is ready" '[ "$(kubectl get pod audit-agent-cka-control-plane -o jsonpath="{.status.containerStatuses[0].ready}")" = true ]'
