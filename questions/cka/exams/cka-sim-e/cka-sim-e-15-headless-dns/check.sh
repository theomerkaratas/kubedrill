source /questions/_shared/exam.sh
eq "Service shard-hl is headless" e-shards svc/shard-hl '{.spec.clusterIP}' None
soon "Both Pods are behind it" '[ "$(kubectl -n e-shards get endpointslices -l kubernetes.io/service-name=shard-hl -o jsonpath="{range .items[*].endpoints[*]}{.addresses[0]}{\"\\n\"}{end}" | grep -c .)" -ge 2 ]'
check "The DNS name of shard-1 is right" file_is /course/sim-e/15/fqdn shard-1.shard-hl.e-shards.svc.cluster.local
