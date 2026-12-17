source /questions/_shared/learn.sh
check "The backup contains the CoreDNS ConfigMap" on "$CONTROLPLANE" "grep -q Corefile /course/sim-a/16/coredns-backup.yaml && grep -q 'kind: ConfigMap' /course/sim-a/16/coredns-backup.yaml"
resolves() { local i; for i in 1 2 3 4 5 6; do kubectl -n project-dns-a exec dns-check -- nslookup "kubernetes.default.svc.$1" && return 0; sleep 4; done; return 1; }
check "kubernetes.default.svc.cluster.local resolves" resolves cluster.local
check "kubernetes.default.svc.corp-internal resolves" resolves corp-internal
