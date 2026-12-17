source /questions/_shared/learn.sh
check "The CRD is cluster-scoped" [ "$(kubectl get crd reports.cr14.example.com -o jsonpath='{.spec.scope}')" = Cluster ]
