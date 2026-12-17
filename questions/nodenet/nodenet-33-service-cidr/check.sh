source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/33/cidr.txt)" = "$(grep -- --service-cluster-ip-range /etc/kubernetes/manifests/kube-apiserver.yaml | cut -d= -f2)" ]'
