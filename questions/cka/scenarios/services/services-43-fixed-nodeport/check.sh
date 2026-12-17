source /questions/_shared/exam.sh
eq "Node port 31907" services-43 svc/status '{.spec.ports[0].nodePort}' 31907
soon "It answers on the node port" 'ip=$(kubectl get node cka-control-plane -o jsonpath="{.status.addresses[0].address}"); curl -sf --max-time 5 "http://$ip:31907" | grep -qi nginx'
