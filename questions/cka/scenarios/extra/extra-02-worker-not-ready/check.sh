source /questions/_shared/constraint.sh
soon "Node cka-worker is Ready" '[ "$(kubectl get node cka-worker -o jsonpath="{.status.conditions[?(@.type==\"Ready\")].status}")" = True ]'
run "The kubelet runs on the worker and starts at boot" 'ssh -o BatchMode=yes cka-worker "systemctl is-active kubelet && systemctl is-enabled kubelet"'
frozen "The node was not removed and joined again" n02 node/cka-worker default '{.metadata.uid}'
