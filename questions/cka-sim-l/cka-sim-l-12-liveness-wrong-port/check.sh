source /questions/_shared/exam.sh
soon "The Pod is ready" '[ "$(kubectl -n l-notice get deploy notice-web -o jsonpath="{.status.readyReplicas}")" = 1 ]'
soon "It answers on port 31862" 'ip=$(kubectl get node cka-control-plane -o jsonpath="{.status.addresses[0].address}"); curl -sf --max-time 5 "http://$ip:31862" | grep -qi nginx'
