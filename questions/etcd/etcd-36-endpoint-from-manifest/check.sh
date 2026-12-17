source /questions/_shared/exam.sh
run "The URLs are right" '[ "$(xargs < /course/etcd/36/urls.txt)" = "$(grep -- --listen-client-urls /etc/kubernetes/manifests/etcd.yaml | cut -d= -f2)" ]'
