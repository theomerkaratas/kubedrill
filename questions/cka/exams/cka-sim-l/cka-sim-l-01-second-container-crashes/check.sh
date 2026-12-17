source /questions/_shared/exam.sh
like "Both containers are still there" l-kiosk pod/kiosk '{.spec.containers[*].name}' '^(web logs|logs web)$'
soon "Both containers are ready" '[ "$(kubectl -n l-kiosk get pod kiosk -o jsonpath="{.status.containerStatuses[*].ready}")" = "true true" ]'
soon "The website answers on port 31861" 'ip=$(kubectl get node cka-control-plane -o jsonpath="{.status.addresses[0].address}"); curl -sf --max-time 5 "http://$ip:31861" | grep -qi nginx'
