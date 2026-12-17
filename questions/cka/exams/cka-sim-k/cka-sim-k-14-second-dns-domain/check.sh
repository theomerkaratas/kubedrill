source /questions/_shared/exam.sh
soon "cluster.local still resolves" 'kubectl -n k-dns exec dns-probe -- nslookup kubernetes.default.svc.cluster.local'
soon "drill.internal resolves" 'kubectl -n k-dns exec dns-probe -- nslookup kubernetes.default.svc.drill.internal'
