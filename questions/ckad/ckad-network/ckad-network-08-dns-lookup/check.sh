source /questions/_shared/exam.sh
run "ip.txt has the ClusterIP of store" '[ "$(tr -d "[:space:]" < /course/ckad/dns-lookup/ip.txt)" = "$(kubectl -n ckad-dns-lookup get svc store -o jsonpath="{.spec.clusterIP}")" ]'
run "ip.txt is a single IP address" '[ "$(grep -c . /course/ckad/dns-lookup/ip.txt)" = 1 ] && grep -qE "^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$" /course/ckad/dns-lookup/ip.txt'
