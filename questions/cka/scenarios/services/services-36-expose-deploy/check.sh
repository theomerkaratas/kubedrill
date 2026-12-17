source /questions/_shared/exam.sh
soon "It answers on 9090" 'ip=$(kubectl -n services-36 get svc web-int -o jsonpath="{.spec.clusterIP}") && curl -sf --max-time 5 "http://$ip:9090" | grep -qi nginx'
