source /questions/_shared/constraint.sh
source /questions/_shared/netpol.sh
dns() { local p i; for p in web api; do for i in 1 2 3; do kubectl -n harder-02 exec $p -- nslookup kubernetes.default.svc.cluster.local. && continue 2; sleep 1; done; return 1; done; }
check "web can reach api on 8080" allowed harder-02/web harder-02/api 8080
check "api can reach db on 5432" allowed harder-02/api harder-02/db 5432
check "web and api can resolve DNS names" dns
check "web cannot reach db" blocked harder-02/web harder-02/db 5432
check "db cannot reach api" blocked harder-02/db harder-02/api 8080
check "api cannot reach web" blocked harder-02/api harder-02/web 80
frozen "The deny-all policy is untouched" h02 networkpolicy/deny-all harder-02 '{.metadata.uid} {.spec}'
