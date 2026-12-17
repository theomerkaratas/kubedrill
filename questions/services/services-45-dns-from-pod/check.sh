source /questions/_shared/exam.sh
run "The ClusterIP is saved" '[ "$(xargs < /course/services/45/ip.txt)" = "$(kubectl -n services-45 get svc target -o jsonpath="{.spec.clusterIP}")" ]'
