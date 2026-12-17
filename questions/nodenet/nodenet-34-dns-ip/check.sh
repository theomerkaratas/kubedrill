source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/34/dns.txt)" = "$(kubectl -n kube-system get svc kube-dns -o jsonpath="{.spec.clusterIP}")" ]'
