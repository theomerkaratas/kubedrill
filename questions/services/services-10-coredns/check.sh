source /questions/_shared/learn.sh
check "configmap.txt names the ConfigMap" file_is /course/sv10/configmap.txt coredns
check "domain.txt has the cluster domain" file_is /course/sv10/domain.txt cluster.local
