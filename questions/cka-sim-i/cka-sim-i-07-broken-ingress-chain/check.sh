source /questions/_shared/exam.sh
I=ingress/coral-ing
P='{.spec.rules[0].http.paths[0].backend.service'
eq "Host is coral.kubedrill.localhost" i-coral $I '{.spec.rules[0].host}' coral.kubedrill.localhost
eq "Ingress points at coral-svc" i-coral $I "$P.name}" coral-svc
eq "Ingress uses port 5000" i-coral $I "$P.port.number}" 5000
soon "coral-svc answers on port 5000" 'ip=$(kubectl -n i-coral get svc coral-svc -o jsonpath="{.spec.clusterIP}") && curl -sf --max-time 5 "http://$ip:5000" | grep -q coral'
