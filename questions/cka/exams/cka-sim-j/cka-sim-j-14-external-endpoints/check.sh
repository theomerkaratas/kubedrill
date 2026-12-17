source /questions/_shared/exam.sh
eq "The Service still has port 80" j-legacy svc/legacy-web '{.spec.ports[0].port}' 80
soon "The webserver answers through the Service" 'ip=$(kubectl -n j-legacy get svc legacy-web -o jsonpath="{.spec.clusterIP}") && curl -sf --max-time 5 "http://$ip" | grep -q legacy-ok'
