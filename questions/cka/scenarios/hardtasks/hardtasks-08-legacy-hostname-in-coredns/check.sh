source /questions/_shared/constraint.sh
run "The backup is the ConfigMap from before the change" 'grep -q "kind: ConfigMap" /course/hard/8/coredns-before.yaml && grep -q Corefile /course/hard/8/coredns-before.yaml && ! grep -q mainframe /course/hard/8/coredns-before.yaml'
soon "mainframe.corp.test resolves to 10.99.42.7" 'kubectl -n hard-dns exec resolver -- nslookup -type=a mainframe.corp.test | grep -q 10.99.42.7'
soon "Cluster names still resolve" 'kubectl -n hard-dns exec resolver -- nslookup kubernetes.default.svc.cluster.local'
