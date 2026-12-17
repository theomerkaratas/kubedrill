source /questions/_shared/exam.sh
run "The range is correct" '[ "$(tr -d "[:space:]" < /course/nodenet-28/range)" = "$(grep -oP -- "--service-cluster-ip-range=\K.*" /etc/kubernetes/manifests/kube-apiserver.yaml)" ]'
