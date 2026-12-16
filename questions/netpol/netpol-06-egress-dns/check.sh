source /questions/_shared/netpol.sh
dns() { local i; for i in 1 2 3; do kubectl -n np-jobs exec worker -- nslookup kubernetes.default.svc.cluster.local. && return 0; sleep 1; done; return 1; }
check "NetworkPolicy worker-egress exists" exists np-jobs worker-egress
check "worker can resolve DNS names" dns
check "worker can reach cache on port 6379" allowed np-jobs/worker np-jobs/cache 6379
check "worker cannot reach billing" blocked np-jobs/worker np-jobs/billing 80
check "Other Pods are not restricted" allowed np-jobs/cache np-jobs/billing 80
