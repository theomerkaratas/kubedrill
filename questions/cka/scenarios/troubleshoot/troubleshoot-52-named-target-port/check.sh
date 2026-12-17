source /questions/_shared/exam.sh
soon "cart answers" 'ip=$(kubectl -n troubleshoot-52 get svc cart -o jsonpath="{.spec.clusterIP}") && curl -sf --max-time 5 "http://$ip" | grep -qi nginx'
