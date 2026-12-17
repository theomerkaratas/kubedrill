source /questions/_shared/exam.sh
soon "The website answers on port 31842" 'curl -sf --max-time 5 http://127.0.0.1:31842 | grep -qi nginx || { ip=$(kubectl get node cka-control-plane -o jsonpath="{.status.addresses[0].address}"); curl -sf --max-time 5 "http://$ip:31842" | grep -qi nginx; }'
